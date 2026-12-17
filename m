Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520665;
	b=g2I24dUOagPlymSgwLQhIWqNhuDkkGtIK65X5Jvi50coqTK5rrKeNIKeaYIy3yxxUZyf
	 TFF5LWtn5R3MRd1rdlOfy1OjE2BWB86JT0hAIw+LB3NbsLl8Oa+/vRzohlfTuYShJCX/f
	 lLgO22Zb4MWEViUlqJqeFat+sH1AEhNMaS4iPfE2j4eJMJINxhHNxRQGnwdSHaPPxZVSw
	 +cS4uSpkKj8tOByGnvgMi16HY7xHgsepcJS7JH8UpSMldFaktoZLgKxZOvyLAdXemz2bb
	 /n8i8aRcDfEVXQxTL86LU2PSbN/sqcu0zAv1XmQbMGVqARdh2XXU89jBGhmUtimXq0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520665;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=iaHKVtJ0VbXh0UHuMSqnmadxvahoBGr9EoSKwEHKoPE=;
	b=hG5vtBYmjDoCCakw1v7vTl5lUC9JfPz7w6IW/uatkUyJdqnKg7o0nzGpo43UUmT7kIml
	 jfG+uBk0fmbBWEhcCC8mDENdeIc1xxj2l1enx0rriunLFkqPho1SI7bZRCXrOvZ0NlrCd
	 avIE7G29GULeLS8EuA9VUQcxbYUBeppxY9ywnKV2dQtVJhfE/7jbskDgWo+m35N2KAEDV
	 P/n0bvrTqCH7/UEsbEcsJlT6tSoljtW6pu9xSPYvel/sYLiGPAxSuCZXBW6hGaOgHzUOx
	 gpYJiVnsTaA9FbSJYeuEuTmyZ16ZEn2EneEQklwqt0WxwQOJu9qAzcrzjDpjHHD2RMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="vD4VuIO/";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B99A606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B99A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vD4VuIO/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F17DD1A1AF7;
	Thu, 17 Dec 2026 15:17:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C57FF604ED;
	Thu, 17 Dec 2026 15:17:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7486C103C1249;
	Thu, 17 Dec 2026 16:17:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=iaHKVtJ0VbXh0UHuMSqnmadxvahoBGr9EoSKwEHKoPE=;
	b=vD4VuIO/W/Q3e4DzOWDRgRq/+zypQZ/rx2G2wah2uqcc82Fr0VtO2+mAmf6dqP5vbLr6t4
	DPSWVB8Zs2NkcSg5tS0elYfemx4uWRjn4DRj283BYRZZ7J3ZhGbU/YbnY8hOuBH8RUfey6
	FP704gnUNVXqax8W2OSKBngZU9gP90RMvwNEKxpfnukFWUCuEOiSsOizbPMavrFyCGlK5W
	+nfSU3AbHfsxR0wkWcHjLLpsCA0JbOj3mxv9vebxtMJgyDCqsFZLvpi7sQeBsFdRVe/4ge
	WYsipv8Ui4IXSrs1FpWX7BKNk+2GQNwG+SfzdtUgwuGfxr7nQlAVwfSqQAeRZA==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Thu, 17 Dec 2026 16:17:23 +0100
Subject: [PATCH bpf-next 1/8] samples/bpf: remove already dropped tests
 from gitignore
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
Message-Id: <20261217-drop_kprobe_samples-v1-1-561ac9b1a3b9@bootlin.com>
References: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
In-Reply-To: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Rong Tao <rongtao@cestc.cn>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

tracex2 and tracex7 samples have been removed by older commits, but the
.gitignore file has not been updated accordingly.

Remove tracex2 from the .gitignore file as it is not part of the samples
anymore.

Fixes: 46f4ea04e053 ("samples/bpf: Remove sample tracex2")
Fixes: 118740b87015 ("samples/bpf: remove obsolete tracing related tests")
Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore | 2 --
 1 file changed, 2 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 298124e90c04..b5b2ba63bea6 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -28,11 +28,9 @@ test_map_in_map
 test_probe_write_user
 trace_output
 tracex1
-tracex2
 tracex3
 tracex4
 tracex5
-tracex7
 xdp_adjust_tail
 xdp_fwd
 xdp_router_ipv4

-- 
2.56.1

