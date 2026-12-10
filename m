Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902851;
	b=yxNkwnKGcYHD7d3Boz5R2Xq1oyqtH/c7AGciLSkmWlgGitAe4uYyrmhyOcZVnCtGqnmb
	 1El34yzwmtxfTEKgTzSIs2y+6zF84UR8jYs7+FXPHQC2eGhYzcNFH1oa5JZEqwqkpWExz
	 l9nVsfB25hVrxyxQEnUFpIHOZHD5vPSmSxrlcZGG9fZbccdATwfgH8oLQSCllauNcYAIR
	 0U8zT+ecC6RM5fF479YlFBjcMdHcqfYZlwqiIE4Gkc7Sp7SqO8sp9zPncZO00ZCFe3p7b
	 khXP+FWgF3d0rmJMbBKymV6nAMaPq/HVq/3/fWkeME5+5aKykBvtVXWQAt6AK7+l/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uULphhcBVNedBSMbBNb93fctNZY6l9s3xrYMLnre9do=;
	b=vZZMGZZSmqwqrgwVhIXc9sFYhzu24Xb6xEBgm2PHDK0mJ7sgpa84wLbYEu0GqaIdQ0Rl
	 KeHMGSd/vwDGqFuOP1U1qnD54zxkivrtv1owm7WuQcP9dyy59OedzsdIPUiMVSG5GCaL0
	 9LQEMSEjJXXmn3+OrRjMxFwh2yRl5vViDsreTVHQAZCcMQ1gHBk4GHCizehjsH5zcjNDO
	 paJDgMG4PtwhhYKypsOvI/TLxmRDJLYV+dOeBZWzfKt1uWWfmOQ3q0ySKb5H5w0vUgZIX
	 r4CBPp6xIrv3CD2C/ykQ6X+iTt+fOgOi3+5aK28p0CM9LJM6nXym16JOuI4/8gOFhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=G1SeZpea;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7E8606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7E8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=G1SeZpea
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9LcrND3494931;
	Thu, 10 Dec 2026 11:40:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=uULphh
	cBVNedBSMbBNb93fctNZY6l9s3xrYMLnre9do=; b=G1SeZpeaO/46iWi9YI2osW
	S53+5xEvz+T+lBqRQ1WRCkJB/FGG7XPVy8QE5L3s9NwgtZy8Uzv1QUrp/xSK9dPF
	La/xMB0PelVh6dCabj/Gg0tAbHeDxAe6uuzRfB56662zqZKiLV1JjncOYtHzYReu
	RnrQ92pgxVPXYuRycFLXXcZ2p4pTt8srkEQ5FpD1gwcbe12TXNylOAOn/hqwGmvs
	3Ae3jYrIKGyTW5MEo4bf+2g5MeMh/DLLyFPRHY0+f7B7vjZbDChw1d84ZYW6KY0X
	LAAECOxWr8RkOStFOzPGtNNFVZjb3T+g9W6IrnnctYFdcx3MAYe6NslVSqQItehw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71qnd23-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:40:40 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAnYp42876903;
	Thu, 10 Dec 2026 11:40:39 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxg4h6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 11:40:39 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BABec7F11207214
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 11:40:38 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9414D5804E;
	Thu, 10 Dec 2026 11:40:38 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A9EC35803F;
	Thu, 10 Dec 2026 11:40:34 +0000 (GMT)
Received: from [9.123.7.57] (unknown [9.123.7.57])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 11:40:34 +0000 (GMT)
Message-ID: <771a9a6f-6404-4f7c-bec5-84a711009247@linux.ibm.com>
Date: Thu, 10 Dec 2026 17:10:32 +0530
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
Subject: Re: [PATCH] list: make list_count_nodes() take a const head
To: Ziran Zhang <zhangcoder@yeah.net>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        "Paul E . McKenney" <paulmck@kernel.org>,
        David Howells
 <dhowells@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
        Jordan R Abrahams-Whitehead <ajordanr@google.com>,
        Marco Elver <elver@google.com>, Edward Cree <ecree.xilinx@gmail.com>,
        Simona Vetter <simona.vetter@ffwll.ch>
Cc: linux-kernel@vger.kernel.org
References: <20261210035253.15653-1-zhangcoder@yeah.net>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261210035253.15653-1-zhangcoder@yeah.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: gU6OFny0Sf7FgIy1FV2oIFB2xxJxJjP_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX/pHa8fGNLpv7
 AzYhyc+lQIdE56VQAqgxHRbUwA7o8N+WeOx2fxe36LJrSS6oVQRey68LpyEBNm6lpPHuR6oWgum
 /Twai3V8L/l41HIPQ6DDn4cJL4mTzZg5WRf7o8F67bpG5jjdRh2/Fk8G5GBYqo32z4jtyLELeaS
 u5lpGJ2uXpvnXun7k97VjtyQy6NAmGRMqlC79D1ehiUf70F1kY4EbJ13ykrn7mmVKB8s/tZFa6d
 mozi3tjV6hsYaEoSh+0sjBz5N54C/hAuxQvGzF+jPNrBL97lyp1lZNluf3hUSi6yDeZCie4D0vx
 xO2Gw05H5vbglKpQf3cBD2fKld2DlbumQzQ6vHHw5cWzhokrP1JANE7bCDYgzXqZ4//Qf4seoyE
 IKRMFJbG7A4KEF2BDE7GfFbT51v8a83iZ71Kid/EyIg4U7FgjQquR+6jyw9O3QT9tGAFfGdYHOt
 XYgSEIhmeP33P93LcjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfXy5nvfvT50YgG
 vkwoeROF87Gw3gifJ8sNJ4Ss5gxGOzHtRNAb8tI6PJUB7MoVGrMBXKSYiwrlGyaRBkWa6IVA94P
 Zl8sblrmQp7AHEfx+JC71nAWtQvOcwA=
X-Proofpoint-GUID: dmZr6a4WFvyoJzHK6S21oiusH00UJXM9
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b1a8fb8 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=KtC3Zy30AAAA:8
 a=VnNF1IyMAAAA:8 a=3s2ID2w5TZy87_3HzhgA:9 a=QEXdDO2ut3YA:10 a=ABYqG1KasHQA:10
 a=ZiCp3jveahJobFVY1DVN:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1011 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100045

On 12/10/26 9:22 AM, Ziran Zhang wrote:
> list_count_nodes() never modifies the head it traverses,
> so make the head argument const.
> 
> No functional change.
> 
> Signed-off-by: Ziran Zhang<zhangcoder@yeah.net>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
