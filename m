Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979227;
	b=lZgcY0sNe/Vg7b18y7CA0iuo2//seGU9Q/URj29Ud8EsAs96ofprTanLmNGiduR31jJW
	 F62XxNGVbLtHIXXlFsQWj1nO2+ZZ9YFq7fA0Sq+W2zYrDkjWGFx+cjvrfB6c0Y4huW7ro
	 QkCdl0EljD9wz3InnojjhOIIaVAnRWXRU8237tmstqzhj0VErjgK8SLVHHn/W1Q2/bmxb
	 lQCr4kSCUpMsLT6T56TUCicuDGHUUpAjdWyjFjp3cN4ar+HVGptT7IP74Ho7yCXxbdv6v
	 vg18GdEYgTNdBwYR3KoPNafwJvuuqVYCXRYIFIz4q91xQR1PfSy2d6RbUJBGwQdZk6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z86YObA5Nodnui+7pjUakbLiKsGPbdLig7ttXp34A2Q=;
	b=L3v1+IyCVBUcDiG7bdtXQ0wxVxP57UrqYUVtg+lceOZ38IutRzcJjxumSBzGEFjpCsn8
	 oSt+Ehm7PmgNMb0Mqp/uso3ZJEwqvWoF/PBUxSB+Ypr6KDANlkMGTnzBW2RUoIbQaQhE3
	 miaD0vNs3U/O3qBIxu4h+uI4Mfh8Qyg8ZMxNOxzRE/mvH5ovKFDOiObAkAMxHSVdcjNzX
	 L+eTkN5fdN2ms5zeZxFH4mhoj88sY2fXCl0vATbHN8cov0aGUmnnTdlZB/69gggUOWLZC
	 YQfnJNgj8i75/S2GrDHliXWscPe3SpGfECWWOwN2Z9aDXQS5pNJwDDOyrt/ok1k3ZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DBcz1h+Y;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6D3606A688
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6D3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DBcz1h+Y
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB7eEpq762564;
	Fri, 11 Dec 2026 08:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Z86YOb
	A5Nodnui+7pjUakbLiKsGPbdLig7ttXp34A2Q=; b=DBcz1h+YvVSXtu2RYLQUFP
	hma+ROpGrDvtau+3dru8W7I0AqADQPgYCO+279hpeeOpQW9icdf2G6FbYzyh08+P
	+ch4Yi7IwnjO+aXrDeeLJuhKvbY5l3NtnoB3hEsJy31esDrhDt4U2bfao5M+LQMj
	AWJGM1WLrA6sN+Q/qdMSKF6NzzunHgUvdngbgk1y8cb7XxITOI4nZ2haX/huUPpJ
	y6krIvO6W8ZO7FuZQ02SHSTTIOY8AJ/2Lu6zv11LxcTGN67stUcuGvWqgR++x815
	BXQCDXScvhOwZOifDH7ZUiJ5lz8kJgTdWafwDhno6fuQMDqQbYhgEIDSKPBYCzxw
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab4e8b8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 08:53:29 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nO8p147245;
	Fri, 11 Dec 2026 08:53:28 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jftnxmp95-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 08:53:28 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BB8rRrC61997494
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 08:53:28 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D95DF58056;
	Fri, 11 Dec 2026 08:53:27 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C74C95805A;
	Fri, 11 Dec 2026 08:53:25 +0000 (GMT)
Received: from [9.61.105.196] (unknown [9.61.105.196])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 08:53:25 +0000 (GMT)
Message-ID: <30a6e9d0-94d3-4320-9f6b-00c25082eee4@linux.ibm.com>
Date: Fri, 11 Dec 2026 14:23:24 +0530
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
Subject: Re: [PATCH v4] nvmet: fix passthru reference lifecycle and locking
 races
To: luob87709@gmail.com, Christoph Hellwig <hch@lst.de>,
        Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261211035746.500-1-luob87709@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261211035746.500-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX1BfbwuOujrMG
 5sH4AkPVlGe8TwHtCLAAjJWgB/CwvQVo7fGF94X/UmGkDPu/6oNxKLi07pbhXotoaWKXIHVaL1U
 lppzpHFVelZvnAtJYUg6Dh33nm/9gjFhX7HRb6wR68pRouxAfXKEksnUc2Nfd2QHK14JlTtF5Vo
 4dKl/AQrRYuUPhb8dGla5Y7p/cBp6BuVOjw6kADgdEL/2aT92BcQK0vOhLHuF3OGLxmB7VhyjVk
 eJm82IOrS41TWWVL7XRS8FYZl5nVGuTVuYImRqQt0+1l23/cRb2AGvQjsIQp/YYSNDqjdLJMWOf
 f6y76XdBlncT/ZlyxCEnR27LmzRRzEV0s+4g+mvJNntKxaEslv9vGeGaz4hJFdaIOZuqT7Kt8vG
 fuZhZHsJLy5v1RBtHb4TarJ5d86hFcD2RS1sTMZzkWiDbN1JYRsZhF6uji2bn36ydsEtQoxnSss
 peSAuxFiDJ30+eEIZAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX/MRfcCIGVgTl
 UP09CXVr4FhirP0c9Km+UlRNKsBHlduh+igy583Ae39l+B9rDoWfpUM1oA0U5qXazFvEvqg8EDj
 yPy5eMTvh2C0ZcP0O+dCBbcfidAv328=
X-Proofpoint-GUID: 9IBeVCSljLrUeR_zNnMXM_xAJ54qirQf
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b1bba0a cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=nGOWhq5gosctDyFaYgMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: iF4MoK4Uc4LYkAK08KNsFo8DoAzcftyC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033

On 12/11/26 9:27 AM, Bin Luo via B4 Relay wrote:
> From: Bin Luo<luob87709@gmail.com>
> 
> Commit 5e12d81874a1 ("nvmet: fix use-after-free in passthru I/O hotpath")
> introduced a percpu_ref and NVMET_PASSTHRU_ENABLED flag to drain in-flight
> passthru I/Os during disable, but left three lifecycle and locking races:
> 
> 1. nvmet_get_passthru_ref() is deferred until req->execute runs in
>     nvmet_passthru_execute_cmd() or nvmet_passthru_set_host_behaviour(),
>     after nvmet_req_init() has already returned. If passthru is disabled
>     and re-enabled while a parsed request is still queued,
>     nvmet_passthru_ctrl_enable() calls percpu_ref_init(&passthru->ref)
>     before initializing passthru->ctrl, nvme_get_ctrl(), __module_get(),
>     or setting NVMET_PASSTHRU_ENABLED. A concurrent percpu_ref_tryget_live()
>     both violates the percpu_ref init/exit contract and can succeed while
>     passthru->ctrl is still NULL, leading to a NULL pointer dereference on
>     ctrl->admin_q.
> 
> 2. nvmet_alloc_ctrl() calls nvmet_init_cap() before taking subsys->lock,
>     so nvmet_passthrough_override_cap() dereferences
>     ctrl->subsys->passthru->ctrl without holding subsys->lock or a passthru
>     reference, racing with __nvmet_passthru_ctrl_disable() clearing and
>     releasing passthru->ctrl.
> 
> 3. __nvmet_passthru_ctrl_disable() clears NVMET_PASSTHRU_ENABLED and
>     unlocks subsys->lock while waiting for in-flight requests to drain,
>     leaving passthru->ctrl non-NULL. Callers holding subsys->lock
>     (nvmet_ns_enable() and nvmet_subsys_attr_version_store_locked()) still
>     checked nvmet_is_passthru_subsys(), allowing regular namespaces to be
>     enabled concurrently with a draining passthru controller and allowing
>     attr_version updates to be clobbered when disable finishes.
> 
> Fix these by:
> - Publishing subsys->passthru with smp_store_release() (paired with
>    READ_ONCE() address-dependent loads in lockless readers) and setting
>    NVMET_PASSTHRU_ENABLED with release ordering only after passthru->ref,
>    passthru->ctrl, and module/controller references are initialized.
> - Acquiring passthru->ref inside nvmet_req_init() (in
>    nvmet_setup_passthru_command() and nvmet_parse_passthru_admin_cmd())
>    under rcu_read_lock() after test_bit_acquire(NVMET_PASSTHRU_ENABLED),
>    mirroring nvmet_req_find_ns(), storing the pinned struct nvmet_passthru
>    pointer directly on struct nvmet_req (like req->ns and req->pc_ref),
>    and releasing it in nvmet_req_uninit() as well as __nvmet_req_complete().
> - Adding nvmet_is_passthru_subsys_locked() to check passthru->ctrl under
>    subsys->lock in nvmet_ns_enable(), nvmet_init_cap(), and
>    nvmet_subsys_attr_version_store_locked(), and moving nvmet_init_cap()
>    under subsys->lock in nvmet_alloc_ctrl().
> 
> Fixes: 77d651a65569 ("nvmet: looks at the passthrough controller when initializing CAP")
> Fixes: 5e12d81874a1 ("nvmet: fix use-after-free in passthru I/O hotpath")
> Signed-off-by: Bin Luo<luob87709@gmail.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>



