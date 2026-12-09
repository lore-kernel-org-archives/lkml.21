Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807498;
	b=hWXbmBxBmvlyDwGC+ClmnbmIvnx/sZ1Nq0hUbRw7RQK9B5FGDLn8bGtFtTDb/nBhcR8V
	 UOVeBOp9zBFXGJmsu9uPnDyhlKgcbHjNV940F4fd3DR+o/TMVFo97+RPuyI5/tMFkGQGM
	 aCrBVWgAoDmXxBUHi4vsvHe37urdsDHmKhOVTDO3QiSPtiFtlT9/r6vyPLNDuG50opGZL
	 7eh/kjdzCT2fFLCKhTBxajOgUzYClC8pZb7/NEHpBUh3EVTknoZ9TtVi0V4UUDV33H4JR
	 d53jYftQtj668CUffgShg6qAaTwjySQi0iKCIEa4xcggG0x0rpLPdrc89Ebs/b4rYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
	b=M9ljCP/TLW+GZywKA2aa/7WPZNwfQKrWK+jIJJz9BKzHGbQmAkINHkY0ai+qT+aZidqy
	 ipsucNQv/ijAO9NtcbOv00VoASqdv2P4dq+wVUtU+Hv0K5stEWHNqnCM8VahkbPgpJTRE
	 E3WOD48E2K+W5phUPrEu8pekOOri7d2nv/MXdtqtUTf9HmoAmybPR86N/WdmLNdi9Epcs
	 Xcj52LI8BifcL8c5FXcsC2bf6wf8dCQghCY/q+NBnDhwTbd/1P6AV8kVr8WseEj1+JHet
	 UU1HoFn9E17lnFwhKNAo8qs1D5pMyWB7pthCiK+8xSjeTl4ppCtcEfMe9rTXOqDK1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fuKIe/At";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jApaIe6E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3041C606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3041C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fuKIe/At;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jApaIe6E
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aFbg1011761
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 09:11:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=; b=fuKIe/At7vOIVYQx
	As1AN/ozEwfedaye/M9VW3YblGTQlGCbwohicBPSqtjBIyksQ9W5WEH+f+/Sv+9p
	GK3qygaT+i5dDIFniRKT6K8zyxBMgjmSx2gnYQD79vnw80cC+vL2gZSys74ATgMW
	S3HG9kLKKtETDLlFZhrjfDCS9eLC6VKNpRbmrlHyBiDcdq8KKR+6AILX1ZeN/4rr
	i51iFuS3ChZMc308NcBF1TvbsAcDG/j3WO7HzJMzoU2ai70iM8pm1Dxn8tdd6pEC
	GLstRObtOfy585y4JoZiOQhsUOLUjKP22jDcZ2LPMtPnYdDwODJYW0hRWND7lWg6
	AVcd5A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresakpr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:11:36 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210bbc04abso13248706d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807495; x=1797412295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
        b=jApaIe6EDU3lcrvWqbjVFNhs06nJsqqaEaliDfXNCuclKoAT+z9wRv0qAbvaricSFS
         PONYRpcrQqNxihid3NDiApJuJHdttdBvtHmUVW5Zk4PmHZThJxxgGf8AyrR7ftpfVX5T
         GCyzcjqtCpD/yzWG/jtv4IBmx7FJc7v2T1t3TGepHOYxY6Fs9yWg+JLSjRoZcyQCx9Ym
         JVvJbPGCOeZ4bzcgz2Fm8ZvxK1VKTTB8N1k4VcF6XrB1usKRJdrdLKSOZvOhqzpXblpz
         y8b1BZVQidRIuOCUsVTAR/poeVllUa4qtW7tQku2ZORtTyVWIXXl+xrO222BDwA8+1XE
         waLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807495; x=1797412295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaXLdZNDEfBgSroZ4wniXzFIFsAD4tgDtodgjlqZr9g=;
        b=KZ+f9vfCc4V4UFVRNU2FAigi7qzZGrmcohycrApTXl89nKzHwe/6kfGmSOxCsbiAK0
         uneb63U+TJoucyST/DqpWCDLtgmvGJBt0YvYareCAsroqWausoL+HDz5T9blWW2Z3aJ+
         jECyuyp2AFJ6gVgN9z3RtM0I1TMCWEsjx61/74gd/R3xSGaEVhQRSnbc8kCMmDAB0hiu
         b5pGQ6YyBBAwFQJM1uTyACoBpO2+9o0b76bipOW1Chr6sqSxsWIxM9xb+hkNg4SYSQ2V
         hlWTRVsUajlsvhHAq7kdumYjxAVErUBNPNUyqN37s47umkIF8qR/W3M8c8vJzsZvuO59
         rBIQ==
X-Forwarded-Encrypted: i=1; AL+hErHdMHNBb6j2yMqZBXyMdF5Exh75iSi5bPZHQyXGMIC/9D+bAJJCfy2vlGnax/HT0tSnvmCAnJ9FdbCWSFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z80y/JCsNNpLARrG1I/kB1814NUnvcZImASzgG1cX6kBKD2WmL/
	rAi2oV3tHds8jIVvx1qDHOFtEh62OcwmMWb1uF5KvUDJ9NbesNpThlQ87CdfyadziTkpSAbV0Y5
	6gfgTS/5k54twHZlny7sTVuybCNyHPsd+0w4WdlWrOixtZgBajonV3kEMsfScQ8ZzPXQ=
X-Gm-Gg: AZFdTZcyAUfrnwlL5YFc9ScJsmd8IV9gKmAiBEZbSzOHhgqp4MGHWVEehhbpR/bPsPv
	BPUjE8QK9WcWsAgaHQ4uVsqA0kBlRJbvfUBcLJ8oguJn4GBqTIjd5PcY1J5VUWi5+hi0LEJFGp7
	GOI0auHGkZcWJtNeRvy2ZT7nnswV5FgYf1VWv+o1P6owxxacNDoOim/3VZQpI4PF399H0GrxAuy
	SnJJ1shO4Bh9lC5kxOrTTosI1sdZra0rRpRXYyFdzLhWZe0nyasBdzGMNpktY33wbgMVW9KNK6K
	/ecsoOAqavrs1PXY6EGZwEG3Jk/Wc/Oc2/wxpA9MeSH0kU7c2mwqWoom2ScM7BGkOrbohFOpQi3
	qQdEmMx7uJcR+DL1lHllRUSqQir+gXYQbIJc4aTemm6Q0AvJXPvqBQWm/EBcFxnKRPTu5FgR1iJ
	OTyPJLq5Fobf9++rd+eWxCvKSFI3pdcWAtwe8WFYkR6O/MA7AsKwFWOsyq1basnA==
X-Received: by 2002:a05:622a:4d03:b0:536:458d:525e with SMTP id d75a77b69052e-55e7d9f061bmr24781711cf.37.1796807495210;
        Wed, 09 Dec 2026 01:11:35 -0800 (PST)
X-Received: by 2002:a05:622a:4d03:b0:536:458d:525e with SMTP id d75a77b69052e-55e7d9f061bmr24781261cf.37.1796807494526;
        Wed, 09 Dec 2026 01:11:34 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ced1easm21137005e9.8.2026.12.09.01.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:33 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Kent Gibson <warthog618@gmail.com>,
        Linus Walleij <linusw@kernel.org>, l1za0.sec@gmail.com
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: cdev: fix memory leak in lineinfo_changed_notify
Date: Wed,  9 Dec 2026 10:11:31 +0100
Message-ID: <179680746623.8330.7474076147657705498.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126124751.3184158-1-l1za0.sec@gmail.com>
References: <20260922-gpio-cdev-stack-leak-fixes-v3-1-7a0c7a4299d5@oss.qualcomm.com> <20261126124751.3184158-1-l1za0.sec@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX7AxHiunVCX/v
 Jf1sACdHDNpjsBZP0oD1B7lmXuww5Wqmbs4yLv1QepoD6/82/67H3jBS3FMtWzIVF1kSD1jNQeD
 JusHWIQ5FgY5e9qveG9wmXMgLPbkRco=
X-Proofpoint-ORIG-GUID: ES50O-TSFlPqlZ8_Dp6XhLG95_RhRGPI
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b191b48 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=b_j4O1mCYFW_sobya38A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX3l398KnA3Yyf
 +DRIYYfKWpUZWIBOSbuCdAqYkWjQsRRRyZDQ6tVH5WXIEGpujbEbHDwPC/H0/t/HAeEpRGepZcP
 zo5QZKH01QEdmLhCgskz791jhwkQbS9g2Ny2RI5c3O4KVAl7Yo3/kpS50u9sYjJ4X94OnfVL7EK
 /QzgNKU1VEXri7wOhxbNBZin0VEAxBXsp0HuHObEbg2tgg/PMncH/xP2lVuswtFG1zBoAUQWKtm
 1JzCaZ+kI2p/RJhQkCkS8fy/eBbPDpXPaIiEp16dxuQIrwXn3QrgNEw758BKGqT3bbovb7/j6Rf
 wLvcPyXV/+wx2PuFjW3dUKJ5rqu28wzlNTNVzotqPYHAd3EhLav1hf0G9hS6Xoj+LDySO6MVeQa
 VTg3HzTDHQud2k4uKFDOUC3sc4ZgrWWOYk/3jLFwJHInzJOHxw3gCMD43yBp6GCrhZyJh1rYUzh
 1gXSmRCIuDin8bz2eqw==
X-Proofpoint-GUID: ES50O-TSFlPqlZ8_Dp6XhLG95_RhRGPI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090033


On Thu, 26 Nov 2026 20:47:51 +0800, l1za0.sec@gmail.com wrote:
> Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
> user-space in error path") made gpio_desc_to_lineinfo() return an error
> when the GPIO chip guard cannot be acquired, introducing a new error
> path in lineinfo_changed_notify().
> 
> This error path can be reached when a watched line changes state while
> its GPIO chip is being removed. The state-change path may decide to
> emit a notification while the chip is still present, but before
> gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
> gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
> then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
> Driver unbind, hot-unplug, or device-tree overlay removal can create
> this race with line request, release, or configuration changes.
> 
> [...]

Applied, thanks!

(This is one hell of a commit message for a one-liner...)

[1/1] gpio: cdev: fix memory leak in lineinfo_changed_notify
      https://git.kernel.org/brgl/c/b7ec917b515d0d3cdafc248d7b823b408ee1181c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
