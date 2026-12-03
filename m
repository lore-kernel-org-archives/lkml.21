Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284648;
	b=zN0UmEeo2iYegldd71Dwc/N2WAQlT6zm/i9NNbvoUmkSQ/88flExm6omW25CoII8A5B5
	 J90ODQjBsifPcRrgzXt3wdta9Hp5118LHwf9Lx1cumWMcQiIy0oDG0YUik1E2wtxhk10u
	 Dwt3ecDwFXbB01+mCWa8yYNfFCjnHOviwXxN7b+Oz8+02X2lHaGGhFmiiWDJzvg/us3Tk
	 naYk6fHbGzs/0eM8XFzujpR8Kj5sBfpa9WxN0gK4jjZt0UbggXsYjJI0QhWig5HM0STnj
	 M85RMafhkvASx1bOYlO3qqXxDOtrGmrMbdBt+EYG+OTwmLgf+8cHyx9/ZjC6zE1UHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
	b=ndOc7XbKxjK4WPshYYGYfkr8ELT3nHd47XWanDB4qssY27ONCGME1oG3P8ye80XDp1be
	 HgMl/9RMNqFy2WNZ4CXxmeBzwnZOKauB54NHu4McZiDHFmGxtY0pIS/5pws/b1hsOq1eP
	 BNgrd3Bg5a5XT6QA41qtWrAdlxmy3r7z+TnmWTtbJllPQFY6jWEooffOzbEZ54rUQCKnc
	 01ZRPKl/J0jZN04GRyAy4Skg/9buvQf35ZjtIef/Fl5F142cjyZQFezbAYWiJp0/Fe0sh
	 7mZHmt2KaPc2tQu1hd4I0XVxbV5nbONE3RyiVRU8IP1eZg+6o7i20oaok8ybqjGLeJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2DdiNUx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tu0BobfZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BB9606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3BB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2DdiNUx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tu0BobfZ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jvaZ3224619
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 07:57:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=; b=R2
	DdiNUx0hz02tb0ZKfxvz93rWtj4s133956gqNO4d68yvgJknmg8PRRjz9b7R80yV
	6hpAXM6ijS+Y5SwbQZwnB9XcDXOGRfL5xilzQGUDZuJ/MJ5jaaxzvanVq8T2cnCg
	Yec6V+oIunr4syy4N4vOpYa5vg+z4pYXZIF/9oOKeXO5e5saSGMK70Broevb1Oky
	lck7Ildiq3Rcmbo816yuxEJ31eAsovPuNxZXVTe+8992Ld7cGz8jBOUZ4GqbP+NS
	mrTHbz1OLhhqSJsfoFIMU17bX8vNfdiZvtHiLS9j0khRJqhhQlSTqJcv6M3NxlcY
	5EVyBXsfM72CuioJltHg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyv4as-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:57:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so802244885a.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796284646; x=1796889446; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
        b=Tu0BobfZE1H94jE20JBBvEW6amiUfQOj63BpLDmRUoT5UDtCYKMaeXDTT54TYdwYTO
         mR00y4sVTvWBu6HVg3sHviMx7sWuD/EDWIL2/0AGZl/wcEX8XWVc7k6PJVqeTl8wzJS5
         fuupZsaC3MB6WDlkh4guxF08CErBtif2M3BDO3HH97q2z2tf1pBi9BFlVwuJWHybhkCG
         H/09yyr02D3ZVwNwLG/Ix45WPRZdy4hSnJNbj517YW+qvMTX75a1SbpOhBMjp0QIl9Mf
         EGD7kRcCY337FnFJxujV31b/EufxSGa6FyClebd1wMpjPQeUPmH67n5R5EfIQMLFwdOC
         zrxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284646; x=1796889446;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
        b=JsAQ/gQpHxvgEH+3UzROqk66GfaN1dvp1tcrCBSo3YrC+jwWzIheD/qtOYQAG9UJdo
         NBL0CGPoyor4ORQ04ZoKiR3rPF53wsGBwsfg8FSfn4+xt+wVv19o/D+aL9o3WrFOoZrg
         A+XIbgItMg9RpaYUrLDwp2wjwGWCEPCHkDBIriQEWx3Qmc6WQ/Jqs9hs3sVq/54o8D4D
         NZ2NpsG7lOi+SAdUlGZhDheQskNcnRfwV6iyRtwSebl6CAbamV/JpeCLElLgTdao4GuK
         J+GURnMf/Fc7q9G6YYPyBYpKIs4cL1w1Kuj9vArOflUCFEznJnG9kpS31mG84DNarRuC
         3ang==
X-Gm-Message-State: APuU4Z8d30vVBltE7ss9Pnfo3fs8okqcB5hUMG0G9NphQDjcqkJSD0m0
	GBjnwvMrnqsd3Z9DpKwuIObRGXZ6pe5ZJ/zWns+wTzNRQ/HW2dL6dcpUP4LeXR0/e+JGtciOmeZ
	pjXKTksdmfqkC9TWavENA7ZkzjLYie1lm+1Al24TQvXHvEMW8XSHHrrm1AwShkrVphush21WyUw
	T+eg==
X-Gm-Gg: AZFdTZfilaOqFtKiWP0fCVAP5SQXmcw6sfJE+B/rAQyT9zoTgw4PauTDSgEcObUOgeL
	SI8M+dTpZ/E8JA9aormHoocemkmjzIKQFJeiz9683gnL9woq2j7Eu1N1yIXYmzIXDr0njE7qr/x
	QtSeYeWBiuQrTxylq0sbROpUChvj1D1ktAYRGbdx3ywHUJwDHVRzvsaluKUzS4ljhtxb2skJsY+
	eXoCynG8D2BRovccH45Mxdv1SUJsLxrqR09jes2HCSE4IClM5+FJ0ulOO233V4dYol9zoZPqdQ5
	as9VuCdrETJXAFl7Sr7OqxSvDE7x2ScsCciZgLe6j+tw6b7d4acfZYs0j9oxCHrDXXE59HSjXty
	NjjqGN5OxdG7d4kyEX2YcV2KHVamIjRr2FKEZZNnIl43MmpL5vOZH2v9D/YTQmxW4EkvtLYpS5V
	2dXmz9VRzgRDCIAvEPNshDVbqFBR7eAk+cQJ1gdQdfa20lsZBEBEpmrLBwaTdNehkBcRvzFiIAX
	2o=
X-Received: by 2002:a05:620a:2605:b0:949:70ec:7e7b with SMTP id af79cd13be357-949ba9a030cmr7669760885a.34.1796284645994;
        Wed, 02 Dec 2026 23:57:25 -0800 (PST)
X-Received: by 2002:a05:620a:2605:b0:949:70ec:7e7b with SMTP id af79cd13be357-949ba9a030cmr7669758785a.34.1796284645547;
        Wed, 02 Dec 2026 23:57:25 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1420081766b.45.2026.12.02.23.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:57:24 -0800 (PST)
Date: Thu, 3 Dec 2026 08:57:22 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] TEE fix3 for v7.4
Message-ID: <20261203075722.GA132907@rayden>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Proofpoint-GUID: YKPLrzckGZSJa46m-Lw57MBrkVzt9DZf
X-Proofpoint-ORIG-GUID: YKPLrzckGZSJa46m-Lw57MBrkVzt9DZf
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b1120e6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX2EJZC0rJaAho
 gKMFUsBTlFIZpMfxmDzBuKJZ0uV+G8G9w4OzOVVS4cbrhQYA0DT61SaSZNDZYaMB0ic7Lbdv0AR
 4T9RsXE4dmqoxR3SXJGQ5qFEb7H/a04=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfXyteH5vE76Oq3
 2u96nkitT4MW2vpyzxZAGNfPXNToB/zfJD11/CzsKzuY1hWFQPNmRj5IifEftr7fMd9fsDEIaCW
 WL/OXhEhTa3BhToco1mjgJfogf19jlpORtvq99XH7mKP70Kjccm4H2zIy39mxDnBK5jGjeX7i5Q
 Nh3SrsyeF81CMWAoSI8Eab+ve+nQuDpl9hLliQ4n+1h/pP55xN1E19bRv1DHCd1VKX43wQAZYK0
 tTGbc3Fn1DC5BQ25FgLXxach9neupNSFHab0951LjrOLaHxiSmXQDd7u6m5W/aUnVhmsqX3kq2k
 rU0htEr8mfBOo8ArwTC4AR6XjnHzdfsO0pNTcncVuamfllGIPU0oluA6UI3KZ590L7a6hDg46ak
 7LC0YW2ZyKfqHjqybf+RIYgKAA9+jQ7aI5saVhBYBL3wGiWnqrmoZOes0V+VhgzyO8jCULqcAQ3
 S8WTqIDHNZ38sqiE2hg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030031

Hello soc maintainers,

Please pull this other small fix for the TEE subsystem.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix3-for-v7.4

for you to fetch changes up to 12f2ff98369b3b1072e8ceb98f3bdc13154304bd:

  tee: fix page count in register_shm_helper() error path (2026-11-05 13:44:45 +0100)

----------------------------------------------------------------
TEE: fix page count in register_shm_helper() error path

----------------------------------------------------------------
Shukai Ni (1):
      tee: fix page count in register_shm_helper() error path

 drivers/tee/tee_shm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
