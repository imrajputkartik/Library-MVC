package learning.mvc.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import learning.mvc.model.Student;

@Controller
public class StudentController {
   Map<Integer, Student> map = new HashMap<>();
   int i= 0;

	@GetMapping("/")
	public String greetings() {
		return "Student-Form";
	}
	
	@PostMapping("/saveStudent")
	public String greeting(@RequestParam(value="id") int id,@RequestParam("name") String name, @RequestParam("no") long no, @RequestParam("adhar") long adhar, @RequestParam("address") String address, Model model) {
		Student student= new Student(id, name, no, adhar, address);
		student.setId(++i);
		map.put(student.getId(), student);
		model.addAttribute("student", student);
		return "Profile";
	}
	
	@GetMapping("/getStudent/{id}")
	public String greetingss(@PathVariable("id") int id, Model model) {
		Student student= map.get(id);
		model.addAttribute("student", student);
		return "Profile";
	}
}
