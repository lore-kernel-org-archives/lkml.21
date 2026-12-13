Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130860;
	b=ZOVz3pqKV2zAvjyZ5lrGjOsk+OfyqUpWgMfwrebsKdE01ICSJ+1qd+EsJO9DQkhIbDoV
	 AOZqMXQ4kWyrWvO9s9qWABl8KKs2qGyMzzzbIRFZaiOSXbFiW+PaGqdP58K++5p7YSt7M
	 zYaFYtEh0LVDoRc+hA9Yi5N+f/c2Cj2lXSsLB41bEFrIJm0/d/T4ZMaYzpeZuYMVxS6uZ
	 X0yMtwHpMZ5b5gaO7Qvf/UZiK+7Zfc2cdmFyqg95rCAw1GhFgHRddw4Ju8INawQ8QECce
	 Ivl/elIbYxZNX5PSuFQV4KaHVnQlClb6B7zSshdhxHn+q8LX9kORxjkReuR87Wp2lew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=;
	b=X2IvHfcnPPTQRAtDdUPqmDttLLHCdNaatnPUSfi+HcsF2YljlqcMiwxCKi3JlqtCrizL
	 SY+pPe1KsVLGA7r2ILWmmH8vFvFXw44A3TLJN8IZkwQa2W7gZOAV+6K6eKbn1QA/fpGZr
	 dtpa5gH28dpezRlQk5KKOTIZwMCxhMHjWtz1dbuEwpuwszWDR7ZQ62cn4w1VX2/uiQvVl
	 yXGieCfpbs1GP45F+v0UGwk3Rxv187DU/l3j42Skp7+Pvh/FT52BEFhsKMnXYoEBpJtvk
	 hzVr4H61kdKXoJ+gfSLXq0/Dg/nE7FLHRp9zIlWr7YExuxB/OaoV+0RgzDqzOUaFIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXcoB2pF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B50606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B50606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXcoB2pF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so3504523eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797130859; x=1797735659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=;
        b=KXcoB2pFZxM3INZkn91VNtKKRtG/ER+tl0uBfZ9o0YAEbR3NRma383esmJfz8H0BoT
         xzZYQioTEmhrFlkMatAZaSEcilo0KVOb8R00OkIlDOgVGE48/f65dPYvBKmf5PKmfVF4
         rWGseqbANDSC15XxBkoFcnQMgUtJLFp/CmnO1zm4R4OBUqfw6hQkIvgllhjNduuIjfd/
         UT1QhQRt0YDudy2f9EghD2xBJ6JCkd+IfGD9f70uJyx8hcdB79biTqKfMBbH0wfINY/z
         gMrBKtncDr9n5Q621T2t9hOz206H+VV/jIDJRitUZCx8Izfahol0R6IiGcdEMKMzQmhK
         3mjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130859; x=1797735659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=;
        b=Hx+ss4dxbBNy0NnELxZfuLxPmPRviK/nFdvmMJS4TMs/4aAZS2RegP272uDjyRdNR3
         cqHzYQFBiwZSiduj4Ph6bsxpK4mBpkcydarvn82+vwu2zeBS7FQ/nYEmC7rHFgptkg75
         xS94JGvM/hm+fkINR5MFIvOwsafo1MLbm1K0mP7iOD1noRyAuVye79oO4uIBBVkJsNNL
         AxZg2ptq0AdYEpyeh0uHa/ikg2TEepdm/Vzksb/NI5Ct7TiWZmdtdDFnkvBK/1aWXQ68
         QeAmGJDQMP/Z7ag8LqWgIlsuH3FhJLeCNnthPGl78cU8vqbBvSxtPstHPmeccPzsUmP/
         WZVQ==
X-Forwarded-Encrypted: i=1; AL+hErGqX08JKCGT9WAqp4n8DenXHvGl42CJlC6A/WaH3xE9CnlVQ+6GjnVUeRu+UFqWabC2aTS3WLAcY3e/Z4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxPSSAXL8H1Jc47N6EdwY7/8nWzbq+cOOzPRIbnjatYS6fSMrj
	hVJOd/i08SxHRZDuxszz3MidIBG+zsQxqv278UuFCkmFLc1nMxILGWpl
X-Gm-Gg: AZFdTZd467B5hJ06GjjV4HHghPU7GyP3ZemDlh9vI6h1I0zgIJsMNyznTGnaQXrky9a
	lm+rGDIB3pxLMS4Fym5wyxyFcS9QAy62BWJwpQ34eOaSud3zvsE/8P7d7OBwC7FKskpMxZKoWEK
	gj93wPmtdF7nks2eXBkdnlkiPZvXv2I1aODf+PKbOJqhzaKk5M00IGCqOx+g9dkzeusTqOWnWEY
	sq9GP63aD6auUfgm/aO9ZwR4dliR1Fsw5x3PGe1cpDY8WEVOTWb5UK9xQ5qsMpzFmMcNxYB5LbP
	Rq4ny+cJE1Ttyi1PYI6qVQIuhI3dNHaRyT8B61lGwXb08cTk211gL2+U5OHDYQkTHq2BSCi5Gcc
	DUhnHLCIa9w9I3/PWEN4oJu5X1xOLWtatpRLtrNj5wQFUkVpzO2Q18Mn3AqGYzxLhUg6bCC9L24
	DVXc9eGN+gg6E3NFrGVgd7Pv48SDWLaU0KAp2aRqtSzatEHczgX18DbbU530wRGGgvkW0UQLsLm
	OF1yH4wIav+ZQxu641CqfEhY/dRsfcM/HIcXRHf0aPbM8BOok+5ViESGqa9jGRD/uQ/5rVY38eE
	ZeqIpiYrCpgYTvCUx3u7bEhvVYYVmjxRmiFZLVbZz5eaV+l/uZPO3Yuxg+8KI/U08vvxAPUMRn4
	=
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr3402616eec.4.1797130859321;
        Sat, 12 Dec 2026 19:00:59 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm22393924eec.6.2026.12.12.19.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:00:58 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rkvdec: disable the IRQ before releasing m2m_dev
Date: Sun, 13 Dec 2026 03:00:47 +0000
Message-ID: <20261213030049.1809090-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
References: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Hao,

I ran this on real hardware: an RK3588 laptop, rkvdec on vdec0
(VDPU381, fdc38000, the only rkvdec node bound there), v7.4-rc6
(292ac9b693fa) plus the board's DT, rkvdec built as a module, decoding
with FFmpeg and the out-of-tree v4l2-request hwaccel. That kernel has no
KASAN, so I could not see the use-after-free itself. This only checks
that the fix does no harm on the remove and re-probe paths:

- 5 unbind/bind cycles idle, 20 unbind/bind cycles each right after a
  decode had ended, and 3 rmmod/insmod cycles the same way. All with no
  job in flight: I did not unbind during a running decode, so the window
  the patch closes was not exercised.
- The decode after each idle re-probe, and after the last cycle of each
  loop, gives the same frames (framemd5) as before. The rkvdec IRQ count
  in /proc/interrupts rises with each of those decodes, so the unpaired
  disable_irq() doesn't leave the line disabled for the next probe. The
  kernel log stays clean. Stock v7.4-rc6 gives the same, as expected
  without KASAN.
- JCT-VC-HEVC_V1 conformance with the patch: 142/147, one stream at a
  time, the same count and the same five failing streams as without it;
  no timeouts.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

One note for ordering: this doesn't apply cleanly on top of Detlev's
multi-core v3 [1], which reworks the same remove path. There the IRQ
belongs to each core device and the handler takes its context from the
core (core->curr_ctx), not from v4l2_m2m_get_curr_priv(), so this fix
would need redoing there; I haven't checked whether a similar window
remains (code reading only, not tested).

[1] https://lore.kernel.org/all/20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com/

Thanks,
Weihong
