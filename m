Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993918;
	b=J5MzA0HOdk+faPEhoiSV6l0DXEUnNBXY6bAw4WzgL2BCuuOirHHXyCuA5LHxTOsJzG0p
	 rd3xyx3FNLqOGbenW5BzQC1w7oQS3BpdUeZx/2ytjDE+AEOzL7e6L2g2CBB1MJSur/FnY
	 nelC/hgLy7U4+1QP4wfnotVs6Tr8T2MpKpqd7vnAxTVNW7m8CRp14OB/OE0Irub6KA3cG
	 yWXntf5qFyCkoWoNxZgDvq3tBhE/ZWXj22XqDEnnD1S8I63mH1cQEXnYX5LB4WB2gFUOz
	 j+CVsAWVg1AwLqFI6b9YPXxoEOuAgZNLWVEZktlWIUCWzQW5JOYgHQzZKE0GkP4Tdlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=;
	b=MqygnxgSBCxuQAX9PxQLDCdeWYd78gPH4OhyRVxtLI9qCh/xjvY6INZ0SCAKTqax4RN+
	 spzo4pV3XMO50X2uK+bGl7gNS3L1UVo9LT44t5bAohVnr1AgUo2nldirh8mdhSp/B9w/u
	 Mq7fQIQjDrfE+xSesUSkqVtBGVXxEdMkOWlCDbPJSNGWQeREutHrRj0nK1/CpIevB4t1T
	 D6UOKtayFsKES5hcYWDv5/sCVyU1DzUI86gHmgxVyb2QZDMjnn5QLZkEqAPHdXYxxWXmT
	 qq5rEZyyk71BjdQQ+2IuByRO89Ap6rFGZ/H1ujGh198nwRKDUkjhApj8x/pkoHFGk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtIBiYF3;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42528606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42528606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtIBiYF3
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04fab527eso9153345ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993917; x=1797598717; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=;
        b=QtIBiYF3tfR02eEwvm6SOO6YMZEKo9+lSQi6ffRo52xtjB6UwHV9S43FuhBVz8Ha/Q
         X5ugRPt9Yqymno633jsUIrMG7kjCWHjmRIODU6xVknt4XCMtHMmVFgHUsl1PHP4xNJME
         8M6i7LbB0jl54lLxPniWHu01asFECLdPPibNM5WC31Yw3vttFdRsaFlGNBts3EX0WcpP
         kyg3E5paUAHZRvelQmcCgyaG3+oXdiP+wS8i2aBJaMHAve4SyKWye64JMG3eA1rM8W8h
         WKBkXWJo/KsFwVV6gd1otnnAcEzk4LjCDxuTYAg/lXeaxGL/lkIWWY4bvOop/+A+8ica
         IQIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993917; x=1797598717;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoqLU+wHX6dWxvky/Elq0uVQvQW47qSQMbgTf66ZVVk=;
        b=dBOYNYx3/TyPWFCGV4mvxY0c1FuTPYuC10rpm0XHrg/+HOEdlr+0cY8GIerHuPQl+d
         rIgY3bqUlaG1lN1AVBz/4XZcLcnjL0aVc33iFHdJw+0v6/XYSwrnEzwKj2RgfaHX/UXs
         MDnbo2YbWDlHx+OtjlKgPdyWVVF+oKuciQvlv8a5WNyr+42J1B17TTr3WEi/pRj9qCLV
         1skNiGfH5JI+QpZhOBx5bfWTSfl7k7saEpsAg2ZUi48EKcxcxoCCZpiEfa4K69YuHnuZ
         GdmAMuEG6vUn9XGE3ks/f+t3VHkGA3WEEzoeFNzGZsVw51ZTWZBpB+AXF3+8riCCW9cj
         Y1Nw==
X-Forwarded-Encrypted: i=1; AL+hErGIlmITghxL7e3nLI/SoiRxuFIMyuq9q+GQSWOlJRd1cLNd5deUri+askRqyx5f/rYB117CdEOWu7l1ynE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs+95JEnlQw3A48HgJIEDbxFQiXGVEa5EwGd4YF0KiokSpOWcI
	QsJAR3chcPGYa7+XDO8wijhPA7ig7OIR9t5XQx4bL1bBCABAvEqbE9xU
X-Gm-Gg: AZFdTZdRxN9Ni6bPIqZQuimz3p41SwCViGjEbLZ0MtwRYAbjdWUF0HkXbr74zAsi7jO
	UgNs+15hajT9f/lAwXRqrrLccwgBqASV+TXaYLxmENJlWSxz0OLA06hcLYZFzhCWjdkzFIDEP3b
	QVhGRNnFfblz2xWvxiEu+ZU1vfVEvpE3XuD3wU2H46ywgf3YSVrWaZw8M7dtFDKTKqn85GNV74G
	cuV+o53M2I0PpVZpDQ2hned4MdythmCFpzwXs/tLA4nBUwYf75CNP+izHNwSCmbqCAbXVAlo39n
	rlg7J/AQ+hAv25ij9D5rmDXc1P1jKfazY/Yu/3X9dR+/FmJUtIU5A7o0vzHhXg0eP+VK0ljNo2U
	/83OZm2jxOuSj+3cbogkJ9Lbq2VNgs0NoWYSbPTXHr9QW+00+eY+hT+APl7xaZ0QqyiBaQ/jWKc
	VeEQ4QoDd0JLDLFbKUwTl4bJOqnj7JTgcoSwJXephSFZnxrG8Nvl430u3Wl5FZYRO8tA2OADLVT
	1uWyY1UO+Kb9qcP/JLRCoH8D/AAbrlHPBam2to41t5cPvTZvC1FEV7XeObFJl/sgdsMpIKsG4yi
	j5WfCEpWGM+WHpbYDar0d8r5Vb0vuaxZCgNNEOz2vsz+b88yHqg5/vsjiGLBx/57z+sbWZnGXne
	7HHSd+Qm0XvO42vR/SUuRAxUErFx0qm1oo2Asvl1bJfeyCkRt8ewCK7VI
X-Received: by 2002:a17:903:fa3:b0:2ef:f662:6bb9 with SMTP id d9443c01a7336-2f47b57ad2emr29236995ad.5.1796993917319;
        Fri, 11 Dec 2026 04:58:37 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99129esm17561045ad.34.2026.12.11.04.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:58:36 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@kernel.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To:
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
References:
 <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
 <179696968787.51584.15403150573113214875@gmail.com>
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Date: Fri, 11 Dec 2026 21:58:33 +0900
Message-ID: <179699391397.41904.12634234885209554362@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Ulf,

I retested the November 27 kernel on the same GK-W7X with firmware 2.18.
Both runs used the same kernel image, DTB and initramfs, with the
cluster state enabled and no PSCI workaround. I used the power button
to suspend and wake the machine, with the RTC alarm disabled.

With the original command line, the MSM display driver was active and
both UCSI ports had power-supply entries. On wake I saw the Huawei
logo, and the boot ID changed, reproducing the November 27 failure.

I then added only modprobe.blacklist=msm and confirmed that simpledrm
was driving the display. After about 61 seconds in suspend, the login
screen returned with the same boot ID. The cluster's genpd S2idle
counter went from 0 to 1 and Rejected stayed at 435. UCSI initialization
had also timed out before suspend in this run, so the comparison does
not isolate MSM as the cause.

The November 17 image also resumed with a cluster S2idle increment.
These are both local 7.3.4 builds. I still don't have an upstream
regression range or a trace of the PSCI argument in the failed run.

I have the machine here and can run further tests. If there's a
particular kernel revision, configuration or trace you'd like me to
try, I'd be happy to test it and report back.

Best regards,
Lee Youngjoon
