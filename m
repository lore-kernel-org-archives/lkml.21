Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551582;
	b=2Ii0UApbdToQVpOiXMsRyidGuXbSWaj3nAMIwYV2XOdBxF2XzmoFQ2quXxInqalGgxK2
	 dPwHJao2DuJs9xFY3LnAM4w8OKeAtO/rYC4ZKbQwI9jOyyKnWN6O/dFilNK1ISwuGj9U0
	 YzLfxjt0LNRgx6hDBBjFp7QWC4mX3DibfthCXLTWtciQuHm4cvjxvtAqSQ8daKn5w5X6v
	 S9ZC6bdScopAYJg5bpczXGFY4lIaPxuwmidPw47G0aKW2cPkEbq8/ZUbI4Ke1V6Anf47w
	 VzbdBS/nvKsaa8qMGgG1429Z5BZYuL1aIrIvSs4jFaRmFt5md+D4JhG0toihSm2KhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=;
	b=ePHBoxtjDzOknPMInaMiIx3hmODimsUcnBDc5nTMNr3P838/WvkFIGvI4BSA22B0cDFu
	 WJs8NchFdx9gDjivkFJW48yDBKZP7Qs5BdzbbIAcHNVQIouHdxQsdC3VrM5V/JtVLWfNV
	 1JjYDq3P4Zx277TZzgZZO99mdHLrNIVbDvENCAL3YbrVQB6fbxmLjn3v4zjZxCX8lJybE
	 pIPN3V0p8FIBWwTxY8uHDhPxwWZryDLFT6e18UIlWg6gXIe/WiG8f9iQG9tpkihjnTzA5
	 +J1R+tgHQ7HpD1I6CzQasjvbUtge5STVHMt8f8/ackd2jAThuEYzXR6huHPoRru2Yfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6wKTYEj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9h4g3wL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854D8606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 854D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6wKTYEj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h9h4g3wL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aZLq2052795
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:06:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=; b=R6wKTYEjzcnUtA+M
	UYlEbxrjHca7K2Bd3q0joFrx0lQM0I7kj2ICCGZuzzr4RxGdH0gVMhLe6z1QdGIv
	gvQYb4hsRH4loFeJ939oL4cwadBM9pB85nqd2tcR4cBEzhjBsNEumXUngeMrq7k8
	if8EHRoMqX5ybMtiSJxovjo4clOphsbszpi+HuYE0wiCGeSlNoD9T7YSx9afImsE
	1ARquHcF2Rn3Lbv52/R2K9j02ti8u5u+fSRvHzyqhFrcBvzEleyTOjQvlwRGq22B
	pENd/+vNqeCIZzJztiT+GlGBCyrjelHg8anNlr9WPtz78ktVDKIR3fMPueWGXu22
	ulpoug==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvua1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:06:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so2749690eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551579; x=1797156379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=;
        b=h9h4g3wLFYAKanQLOSmSM1pZMtFJb144yy3+XIyjEuXjA7HM43dXOpe2kYXg9sxOB/
         l54PLP7iykTICMkRLhLdaLyV2MGdMrclpav4ZL+dVZWhxQ3k+q1DDuGJjC0dqg5HEYRo
         y/yClEfr4is3MjEqhe9UQvWQPVqkUolP69GXgl17nnL15brqb8DM1mCqwz9PtwJzcQp8
         OncWhbt2yyZx6Q56dE+pwru9QSExssuengde0HZ5LPvEDz5aukxJjv+cEPo343z6WUJQ
         1a3SIZSRx+rO0jgAy1jEl/Y186PVKqx75oe4pYzmyZ7ZN+EvyL7Y6f0uwZ4+i24NovmB
         XUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551579; x=1797156379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+I66xPAy5cUZcFq2d7jrV7UT9BZX9gfq3wbtqVNbmq0=;
        b=hrysrgO6YssCuJJr0r1/iYZa+GukvG1wIWeVU5GGMWhDlHS8+8gejVZP3kepOWSyAu
         dexyP6besjx82FlnZfpq6XyVkGqCo9rd/F5z1I3vaBD39Ho5GDuz1bQyj4YinEcdFdS6
         9DBR0akgmwCBl9DWSywcgJ3T1LtHbJKU3z/VzzgpuvEu143CrmM9WNEBJoF1DTZXbdga
         /ePWdG0nOvB0xOCaJYz/gpwKaLcdHccqIOskBmDTlp00f6XHWktfpwtclzNaQ4XJH/rM
         2H6xSM3IplEucYpeu0yf1/WC+lq2am+IwjCZfHJfX/I1tee9ANcQ2Up3atjvCYEY81oF
         xg9Q==
X-Forwarded-Encrypted: i=1; AL+hErGRbZpGPs0scnpSvABt5h82RczfisToniPSm5FrkYTI78R+vfiOf8FcpE6Ti3Ud90QtJH0vDc/dNHbkP7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9NLlgYUzI4o4QxEMiij8HxsBgnKcQ3QZQIr4iSiy7wcGc+sfe
	EjAU7oMr62VpSXHqtaKfnR1K/3RKiDQl5AuXqU5JtUPIlMBzF8fmUaf+Bt17E6dSP0q1lkFJDS1
	UpR8xJWOWWlKg0XBBCk/1LglCjvvZbq7Updt+bGy0nznykSwSZZyqETwD8XnSMAtoj/0=
X-Gm-Gg: AZFdTZfbAjSw+JueMOHWb382IDFRro69nk3+hLiXqGKmZzCGQyrKStW4wDhjzZkRTrO
	XPVqc23YeTQYZis5mqS2BChi+4G+6tNexY1qgc2bcQ9I5eN1TjeOh3Cbjftom/qLJT3yoBMwyxc
	3U3qFrjG/Ww2EpvzBRhwwDL1YMSb4wPxkayFdYfyzDtW5T5ENtefQk/dLdhYQy22bwBQH79GZz8
	XjEtcjSK4HVySE6xkugAynFzb6v7Icjoy+YudyzvV/Y4onCrjLo4TcQNzRoWtP9QZ7vNlk2EoEa
	aPcqm0O9LMf0sl86UQN9/T4ivK1jfpSQ5XubDb3i+YS2qlsE/aIMs+BTplaYPc4aJhDImQ6+RJm
	Q5Fm1tKp40gWbd2jlNxQ+44L2SEPG4d/ffTJPWhkF7ZfqB4SWiyOJs/ii4LAOBA==
X-Received: by 2002:a05:7301:4281:b0:386:d481:8174 with SMTP id 5a478bee46e88-387521d26f6mr7139320eec.36.1796551579153;
        Sun, 06 Dec 2026 02:06:19 -0800 (PST)
X-Received: by 2002:a05:7301:4281:b0:386:d481:8174 with SMTP id 5a478bee46e88-387521d26f6mr7139292eec.36.1796551578469;
        Sun, 06 Dec 2026 02:06:18 -0800 (PST)
Received: from [192.168.19.100] ([38.129.139.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm31929807eec.19.2026.12.06.02.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:06:18 -0800 (PST)
From: Ze Huang <ze.huang@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 18:05:47 +0800
Subject: [PATCH 3/3] selftests: riscv: Check vector ptrace payload and
 header-only writes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-wip-riscv-v-ptrace-expansion-v1-3-51d0c099d4ac@oss.qualcomm.com>
References: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
In-Reply-To: <20261206-wip-riscv-v-ptrace-expansion-v1-0-51d0c099d4ac@oss.qualcomm.com>
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Sergey Matyukevich <geomatsi@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        linux-kernel@vger.kernel.org, Ze Huang <ze.huang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796551560; l=4438;
 i=ze.huang@oss.qualcomm.com; s=20260704; h=from:subject:message-id;
 bh=inxRd0N7GcPFuuPRLRTW9SPT95xv6VQjGv//8BlbnXA=;
 b=7lHv9d3UgfsdfLRYCKAaYho2fuBcpST9fH4+exE2N7TrIPf7MNTZFlTpoht6tewF8WvoRLVn1
 EWoXKgUK2RlCDnuxIUpBbgf7Z5/3taeCmr65qZyrt8aPVlQTVtZzo3Z
X-Developer-Key: i=ze.huang@oss.qualcomm.com; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=
X-Proofpoint-GUID: i-j35xTS_BQsuWILfcSA0_wro0AQGXNt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX3rJwNUX66IYB
 9uNKZb6qV21ArbBPSu3g7+i0QR+EFxtALXczc8XkTGsUDKfTY3rspx8ingH5yIWH2QTOgjNhE2n
 gDmt66jM/58K8aa964P4c8VyiLOdJ67UDZxc2qEHcG3NhnwBsIq4/yqnqwvVL3T8B9m/3k0UhTu
 LU9Rc0ONLB1B9v5UT7viYHlXUkcrKFYt+E9Xpfjomz1JZt30FUDNyYZOj5zJieQ1X7bQF4rNJjX
 iCaE+SPqGQRBj4BmQGtz7B4u82jO7frAJqwi604+DCUxwPpmebf1tpimN8tjegeKfu4keuLNIbR
 iOZmkfq+NgKP3Cm6poxDO7vkoqg0BhLnN6lDp+3HmjOtVHXdr15foZ4jhjXn+U2jbGqCHKiJVyu
 ipNS8AbH++yaXkR9r04p794m0tOvRKSzcz9aWJi/DVxP6Gqms8md+NVvNqHXh62yCE60v57EQmW
 UNEJZ0C9a4Ho7wgdN+Q==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b15339c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=dv2lm53mTTgya1ymT83kTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=OuPxGcRxucrwOi9zvv8A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: i-j35xTS_BQsuWILfcSA0_wro0AQGXNt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX4oxfgCAGrfly
 oHrZY6y0eVwC/C318QM7qRHW9yeGxfWDNDWwfuOrqGVuUqKHB5h72rUacKfAv3dNc7dBKhIXLA6
 wFDODMV5WtoVSeN1KN9YWKOin/g561k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060033

The vstate_ptrace test checks only the first 32-bit element of v31
in the NT_RISCV_VECTOR payload and does not exercise header-only
writes.

Add a test to verify that patterns written to all 32 vector registers
remain intact after tracee resumes. Then invert the userspace payload
and verify that a header-only SETREGSET changes vl without altering the
registers.

Signed-off-by: Ze Huang <ze.huang@oss.qualcomm.com>
---
 .../selftests/riscv/vector/validate_v_ptrace.c     | 115 +++++++++++++++++++++
 1 file changed, 115 insertions(+)

diff --git a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
index b1703094ff78..5eb493df801f 100644
--- a/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
+++ b/tools/testing/selftests/riscv/vector/validate_v_ptrace.c
@@ -362,6 +362,121 @@ TEST(ptrace_v_syscall_clobbering)
 	}
 }
 
+TEST(ptrace_v_full_and_header_update)
+{
+	pid_t pid;
+
+	if (!is_vector_supported() && !is_xtheadvector_supported())
+		SKIP(return, "Vector not supported");
+
+	pid = fork();
+	ASSERT_LE(0, pid)
+		TH_LOG("fork: %m");
+
+	if (pid == 0) {
+		unsigned long vl;
+
+		ASSERT_EQ(0, ptrace(PTRACE_TRACEME, 0, NULL, NULL))
+			TH_LOG("PTRACE_TRACEME: %m");
+
+		if (is_xtheadvector_supported()) {
+			/* vsetvli t4, x0, e16, m2, d1 */
+			asm volatile (
+				".4byte		0b00000000010100000111111011010111\n"
+				"mv		%[new_vl], t4\n"
+				: [new_vl] "=r" (vl) : : "t4");
+		} else {
+			asm volatile (
+				".option push\n"
+				".option arch, +zve32x\n"
+				"vsetvli %[new_vl], x0, e16, m2, tu, mu\n"
+				".option pop\n"
+				: [new_vl] "=r"(vl) : : );
+		}
+
+		asm volatile (
+			".option push\n"
+			".option norvc\n"
+			"ebreak\n"
+			"nop\n"
+			"ebreak\n"
+			"nop\n"
+			"ebreak\n"
+			".option pop\n");
+	} else {
+		struct __riscv_v_regset_state *full_data;
+		struct __riscv_v_regset_state *read_data;
+		unsigned long vlenb = get_vr_len();
+		size_t regset_size;
+		size_t payload_size = vlenb * 32;
+		struct iovec iov;
+		int status;
+		size_t reg, byte;
+
+		/* Wait for the 1st ebreak. */
+		ASSERT_EQ(pid, waitpid(pid, &status, 0));
+		ASSERT_TRUE(WIFSTOPPED(status));
+		ASSERT_EQ(SIGTRAP, WSTOPSIG(status));
+
+		regset_size = sizeof(*full_data) + payload_size;
+		full_data = calloc(1, regset_size);
+		read_data = calloc(1, regset_size);
+		ASSERT_NE(NULL, full_data);
+		ASSERT_NE(NULL, read_data);
+
+		iov.iov_base = full_data;
+		iov.iov_len = sizeof(*full_data);
+
+		/* Preserve the tracee's vector configuration for the full write. */
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+		ASSERT_EQ(sizeof(*full_data), iov.iov_len);
+
+		/* Use distinct patterns to detect register swaps. */
+		for (reg = 0; reg < 32; reg++)
+			for (byte = 0; byte < vlenb; byte++)
+				full_data->vreg[reg * vlenb + byte] =
+					(char)(reg + byte * 37 + (byte >> 8));
+
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		continue_to_next_ebreak(_metadata, pid);
+
+		iov.iov_base = read_data;
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		ASSERT_EQ(regset_size, iov.iov_len);
+		ASSERT_EQ(0, memcmp(full_data->vreg, read_data->vreg, payload_size))
+			TH_LOG("Full vector payload did not round-trip");
+
+		/*
+		 * Change vl to verify the header write takes effect. Invert the
+		 * payload beyond iov_len so an unintended copy is detectable.
+		 */
+		ASSERT_NE(1UL, read_data->vl);
+		read_data->vl = 1;
+		for (byte = 0; byte < payload_size; byte++)
+			read_data->vreg[byte] = (char)~(unsigned char)full_data->vreg[byte];
+		iov.iov_len = sizeof(*read_data);
+		ASSERT_EQ(0, ptrace(PTRACE_SETREGSET, pid, NT_RISCV_VECTOR, &iov));
+
+		continue_to_next_ebreak(_metadata, pid);
+
+		iov.iov_base = read_data;
+		iov.iov_len = regset_size;
+		ASSERT_EQ(0, ptrace(PTRACE_GETREGSET, pid, NT_RISCV_VECTOR, &iov));
+		ASSERT_EQ(regset_size, iov.iov_len);
+		EXPECT_EQ(1UL, read_data->vl);
+		EXPECT_EQ(0, memcmp(full_data->vreg, read_data->vreg, payload_size))
+			TH_LOG("Header-only write changed the vector payload");
+
+		free(full_data);
+		free(read_data);
+		ASSERT_EQ(0, kill(pid, SIGKILL));
+	}
+}
+
 FIXTURE(v_csr_invalid)
 {
 };

-- 
2.56.1

