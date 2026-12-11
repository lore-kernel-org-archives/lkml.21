Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964067;
	b=n/Vh+K4bVulluWDTl7PeXB5GsROmi5mkQq0AJtQHY3ux0nFWN5/8zPiwC8C2cCczhvnl
	 1OgHY7SXNF6lMLM0UMV6VA68bOVytKAPnEFLypVIvUJ4sI4Sfckn1po/Vhz44a6QOhuTm
	 SFaYrtUBwOjavBb4QCsvOeuue06189ekoJW/d89MxoyAFkCn346TzD9Zzt//rsremqmRW
	 3SFSOfeMfZsbOWJAVUU9nHYa+FTMvKmkoXJn9t7ZVlFvaYAkEqq0iWF+FmNOlwzyL3Dpq
	 vJDoe0OwpLFqowpcxah/1yIR8b843f5MLFprxqVQ6H5oQTRGATgMoRqXBbJBKDMdzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pFewNHNCh3I9j6f2U+W5jk2FXzXymxxun21ZnNxBg1w=;
	b=A6GQmXJbik6kUb6cwkTB02qh3eejRx4/lPDsDCvU7mSuhcpkEXb4JK73voh/17dLaTRO
	 iejIFAn3PcTaGVyBYmBXOcWOyQbsxwO+sjL0UwIHOPAVeskOKpSzXtUeIuiRL6AgeWpkg
	 UcS0IzKXjxFmuhzz1DOoNJXrWdy8O13adTgjE39pHWbufR5GNbuBSLY4s4tjKBypC/9fx
	 +oQ0Ep55aOH8ISe5IEgsXA8FTjg+OVDYVJq8jgC8sdNx7un7BarT9NhOOlX/3lR+2Pi1s
	 L+NCyL1oXuM6rQ6Q6Noo6lIl/HtPgxMmQiZoEZbTDQc0hIuTLg0BBScRX5ykcatYbbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ln6FVxCN;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73ED4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73ED4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ln6FVxCN
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so296001a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964067; x=1797568867; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pFewNHNCh3I9j6f2U+W5jk2FXzXymxxun21ZnNxBg1w=;
        b=ln6FVxCN3bxY0Ze+QY47OEwesRQl8GfREMxNQgAbsKi/G+cE4S2jtdkBl3mKWTQySJ
         9xTxLMdUaRTMG1hMZiI7NfRYvkct//p6hFwv7C3uuOY6rJl+mQQHF0YcPbKu+wlg2D74
         2k+S4WCwjwoiISaA6HBvWttDst3Xi/PVLCuJtqvZWsbfvSmTO/izNm+rpW0FFP73rnvc
         U5qTip4ZJGF+yzBi/809B32gVGbbZjQ05dbd+WVzsCktc6Wt7jdlAS81z1l415Bh/ri9
         QGAv5i2BvDIGyrRtOrj3X7Ms0ilbEWE39sA1xvxs7LqgFRr10L8HaQmAmyNrmLlrmB7X
         Zyjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964067; x=1797568867;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pFewNHNCh3I9j6f2U+W5jk2FXzXymxxun21ZnNxBg1w=;
        b=BXAnEjv2zWS4i2RrLLyxy0vhB0Hoako7mvcz6XKC3QpcqSY21BLXu77KeM8D+YcOgf
         08xKNGZOj5zo5yHmjb7ku2CgQRVlMVmjkcN3tWuVM2ErTickW4XcvukryMPbPkYdmo25
         j7FPcA1ad+htlPvZh69lqkimGQdH3Umf6SK8lsFlv6PLB10MV49XKxl5IKvR6OiDZEnp
         RblmLp6MgDi1OpyxhdrKxnXoijzSAfuLBhwzBYqVKICyiql7x6JfkGhY0YzNV6xuJdbw
         oQD31hNIW1QA107DCMANGBcGoI1zY9gCkRQeED9CUb0zfl6fq7ELB2SpPSulXw5lCUPa
         t3lg==
X-Gm-Message-State: AB4q+uEDnfkrxB46ZhPmVpH2kn26GL92bQ3cMzT9P1kok/Rwky/YFDmM
	o+Gncmx2D1JW31u5UpAuCynaX0z2PU5W2QWKk0yQ0UrlLpyw07dkLWAP
X-Gm-Gg: AZFdTZc3rR+dpL7RhvNszPccq4/UkkeqHV8pvZqqrJhxwV6Ez9IBj1w+z+B4ohgo0wz
	JwaKNSSwuXJDZCVNJlQNYhk1nM54TheX57Q03uuu8h3mgOBineqWW81+x1kd7oBl15fVTmDPY3I
	2oG/Kl6ZS9Rpj1pzikKgY6UF7g1Jho2Wdg+Qutf8A1KSFDCrbQ7zOHKjYFaSrFwYr92nK9uoPnV
	fZC1wtc6+WWc7qnIWF/iBsNk9g7CkDZDBSBBC+yvjMgYPKALODWFjVuykMN2W2Xr+Ldn5ZiACiz
	Nd3Jz1BZxaXctRIAXG5+l8/1udg4WXI3zdHjv2d5qx7jDiYyzqDo9v+A0IIswLARQatxyCZqAjX
	L0nUgCZd3bpfvTyDBuwtG0w2E3QQRklxS3nuq2+ZoHlPs4cz8wne7shXzHD++qytftFmL6gaxVa
	uhdvz0meqHOGwDhFBqlXxui62cmvHh8Y7W0RJnHeRaszGObkYKOFnmvRGukRWMgV+NynCo8pSJi
	YBuzMEKoRTwZBFK4tkMNF2kDu3IF7l+vqLoiMCZp9DItsewVgiblsRMqsztW7aVTXoHIPqCmCua
	AbICXtkfQHT7igGcJaN7AdZ/fW6ClZIQkTQB85xH
X-Received: by 2002:a17:90b:568f:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b8ba8818d6mr1160184a91.49.1796964066520;
        Thu, 10 Dec 2026 20:41:06 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm1316319a91.2.2026.12.10.20.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:41:06 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed mapping
Date: Fri, 11 Dec 2026 04:41:01 +0000
Message-ID: <179696406189.2226993.14831402269978738458@gmail.com>
In-Reply-To: <179682498295.1750510.6111917676203606469@gmail.com>
References: <179682498295.1750510.6111917676203606469@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  ice_adv_lnk_speed_maps[] has a 200000 entry, but ice_speed_to_aq_link()
  has no SPEED_200000 case, so advertising a 200000base* mode with
  "ethtool -s" is translated to ICE_AQ_LINK_SPEED_UNKNOWN and
  ice_set_link_ksettings() then rejects the request.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on real hardware (no E830 device available).

Thanks,
Alex
