Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492437;
	b=haYQGNqgHBr7c3KQSW8RZPJDHcepqKJ4ZxqRMXL5e1+zr8BMfXF5vvQKZD7IPLgPFO0D
	 aAVOgrmPHS6zkW0HDe/cCk+5XM8aZ57t9sH/o/ygJqXFLKwPXKeYYj/DXCc3t9K/fo23a
	 DVP0KRS0dsS9++411GrsdIS5xAbaujCL2m1riOYArJa4v/5wHOzLz3m2NKUlVFSxaCe4/
	 A0zWodpbrOIn5FY7bXJY5hB1YB+TJz1kxKpVk65TDeP5vYErgap/BK6P3cEb7S6u5gP0I
	 0TTsp34m4r6X2IuN2/PZodQnd1fEtlEVGL5eZ6Qd0u4RhgOLDdXgHFDZzos2mK/AFOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=UH8Wrm0EHiy3UfSYQHuLd0aY+BnfO4CIRQLLL/tZaqfmw6TmUnVnhMKlUTfAQyGiNOUG
	 5Cz/JYB1xr4plssAqhQ5DoL3LwEXE7nCGTCm0j4c8xVnkrMwr/kleYhyNl379GHBdko8w
	 9OPmVTt8TSxq3kbb4ZVatEtr1WSTU0ogjoR6OARlYg43e3QBsdo0AtvkcwoXidG/fDykh
	 yudkv2/UCRuYny9AMUPEyF3ZCZFQhk9oCjfFwfLnAC2Y7xxdwYsS9NL1GfHI9Wd8gCEdN
	 EZomm9V+mVuxj9UGxnaGEum01o5kp+2Jtn1s8QeZIpxfJRo+eMHy53tKYNX6ogPf2rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqtn+l1A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YRnP/tXP";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6660E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6660E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqtn+l1A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRnP/tXP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bDMP2229588
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:27:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:to; s=qcppdkim1; bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5
	NMpJWZG3hSuFU=; b=nqtn+l1ACPGOY5QDEVMRwYef4b+krHQhyM4uIk8o6n/Tl4
	Wy0Pn9YjIuU3h+Unun7nePCt5Z20cM+NUaX80jZV8US1OktsztNle62VXkzfXesK
	tiqP82+PodlzBcEWfq3xq2y6V+ENrB02ppHiPV9007X6W25rdrsDCdn8im/N+0O5
	sKGFXg5AuLk6mPtVxRKcHYA8IqQiQUNYhxQEVGpLoTdNgr+Bzb9KyzBKh+QBjosL
	EpKFFc3z6qTsxPbQ58uHHgSzmRWam+E/CIFUmQdlA3fuFGKd/WPtfDEeZOracfzi
	ZbktLQHW7v5w0OLkEWTi1T0P0ILqnhtms+BGGK1g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e2qe4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:27:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso492600eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492435; x=1798097235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:to:content-language
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=YRnP/tXPbjvUFwDoMpVbj9l6yYH2Yq4i2KX8Ywze0qeLPzWl485A4yarrSOdxBLTsr
         XP3fZbY1Rjg8VmdjmSjR448RhhLDE4qGYTSZkCsHouYQPrndVPZKGLYl3/uXIjlohArS
         0c3fJ18/TicUG5/WEEH+nZdp2Y9aFTSyGTV14pvf8NjKHVZqgt4Q8+wLy2kCyGeromSx
         JqUdJlyjY4IEc/SZHm7LsLK6yK8CNcpyKYrwEwYlMk6txlFp83Hmd7k4RnZsdk6xV40L
         SENiWFIxfBSztYblDhcti6wH5h/izSVyCmQP2Buun7/lT3b5MX0VoV6Zvmqs5wNqs8Oo
         6eaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492435; x=1798097235;
        h=content-transfer-encoding:content-type:from:to:content-language
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=nXc1cVP2EgPq4C6xbJHEDr1QcEQaeNYlVuGvWYcvdRnxlSS7bokqZYxy+0gmpS8h5/
         PVmwEEbvfx7OHpYhD3yWlU+DvMK79LcLkgrIbVBHcFPliucHgNCUKUN3d/jwgoscv/lZ
         Vr3Cm0wOdr/dQ/XovncpinodlTzKuA8AAyn8D3VSwYCNycUXJntU8Da1EZVgH0nmtSQo
         FsaHrCSc2trYPMTXXpzj0apMYF8LchEbh69mF1znfug0C6TepJ0LzdsX0V8dF8KyiQYl
         BRzR+ImIiHxFCgKzFBvbGznmFpZwAVchzMqMZce5bdkBOnl1P2B7mHNm0a1I8JRLgRrD
         7GDQ==
X-Gm-Message-State: AB4q+uHsIqRp89wA7T2mKx2Mh5kx3/0Xu6ObD6znxz/sQ7rNVRErEcUR
	odmrsCXk74RAsdye+4Z5Nkmm+qEVsZHnNhNQ0fdiHXuoO5e1GCQ5tYr5AxGJgBxdxrcdHv/xH4Q
	F5znl9g5q259AS86QAZZVw8s49slUUSgBtXbi5S223ML4GqVgkKpD7S555S6cbZ/25Y6oMiH/CQ
	==
X-Gm-Gg: AZFdTZc1Nd6St0lwv31W9qNCoLQNqI7qVZ830AzgAj4XF/lRMq+2FyED5jq7nXv2A3p
	tyTCvHBhqEFVQDshK6b+Co61N69J6FGDlrLgKOErpwqzeUdJ1KKMeOnyJjsp1TUoGcyURGDZXnU
	m79UtKp2KRz7MHuJ8Bww+EiArATLCjWA66QpfLzb3KYCA6jl0IEgvCWJOfv6eNUuhGOcgEqQAZN
	b9VyvC0Ve9FwSQ539nYmZrb7ax8v9opPZNtJ1quRQMegcx6nhy1RjkoJMc+EfdAZtfTSZ+AHbIx
	iAYSnnZGE4PMCs1i3if/7U26KnMh0oo9JeS1H3+vQ47ifm+HXj82FIfELB/kvSITCogzU5LLS1/
	FRHr4lJTiceRNNE2coggk7VGr7Xuf10nKbA4jBX+Tac2wHDEe7hg0kshxjQm/tM2QmHZ/UKwqgb
	/VXHJ1sbkU6lqdPbQ=
X-Received: by 2002:a05:693c:88d9:10b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a7268565dmr788973eec.32.1797492435160;
        Wed, 16 Dec 2026 23:27:15 -0800 (PST)
X-Received: by 2002:a05:693c:88d9:10b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a7268565dmr788953eec.32.1797492434452;
        Wed, 16 Dec 2026 23:27:14 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm17744640eec.11.2026.12.16.23.27.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:27:13 -0800 (PST)
Message-ID: <c23be4f1-da20-4248-b229-a26eac2c807d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:57:11 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-kernel@vger.kernel.org
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b238ed4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=s5jvgZ67dGcA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=tclcd6dtLQvEqt9_mmAA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: TUr6EyQcTmL1GI6YK69zStboSmVWdwPf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX/EMiSXzqHHln
 S5371cMp85Hc50Lm0RNqyTFRtPZDUF11b1vybYlA7eSBHyILY+HY34A/4fqyK6zHiqZiXmsv48T
 lXK6Chmcc14tea3AfzSiLOOFZ72grP4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfXz0icf5Iw/9Fi
 gYErv7ApaaIZSZpt2yFW8V8sCANmKNpVhHjVUX1QmrNatOvay4iccDVkSvixUoAC80lnsr84Syu
 HPggemm3pQQsTPvZkSk+KqsROCluinxT5FerbFiy9uxw7cOwvJEtkMY+WvTwbh9D3z6MbzR96Hq
 V8ACHvLxx+2ds/i6vTlQUlrdzIYjFsdA3r6sx31qbm0I5uPZSTfDnqioQHs7Oz36jY7ZTmGT1E0
 L3afgmJpyGx7PqmhYA3e19sIbtk4r8s9oUjNnrxB74ZtSEsPtKNcun9St+XTnRnodCF0tiZGTUw
 /n782bXI/58QNKBteUK31nT9KTVqrnU6FiJ6SGQ4LqO6mL1xLiQyxBYxgO2agvSQdoKWL0F5WVA
 zfQuF1YaSY+/2e3XpaNF90awUhawbfrJKyIPSrI5NsGlMMoTzpE4ZOZoULjRTAo+AKGHLSBdbpH
 RLQLCATD1p0QrLhmjaQ==
X-Proofpoint-ORIG-GUID: TUr6EyQcTmL1GI6YK69zStboSmVWdwPf
X-Proofpoint-Virus-Version: 
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170029

