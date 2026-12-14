Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214237;
	b=uyiOn1P000O0jw6Vdco8FJiHjccyoPBijzTGAA0lR9mObvTUKz02++I0Bo63RIvLO7rs
	 6l/7Q1RFr79DdEPDKp/2LMgO/tB3rnNzHt1hZI1MVo3yGe/lNWjUk38AN312w4ZUm4nFB
	 fGbxRFStrb1di9Nt+YAzdWwh3B9Obtg8hSPsyrGrR4lBB+1+vY0tQBs61ayPF88IhmYU3
	 PThBpKwx0jfxMMZ+nFy2zNiT9B2J0Ldr5bNG3r3/qKUAH+Yz38r2HF/CjpuwK39U+2SOZ
	 v3wFwuPU+nkxJvTk3M+QeOBc9v7fsTJAIOjhinVB+Fcxya5d/eHfGhzHH4TKJcv+qRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
	b=czYN6VlaRhycSwwU4lrmupfYpXC1dVdG6tOWW2SeucKhi0flZpH83y+0pzZIwXBuQDl6
	 fgFfDbJ/7KdU7TsHMPWPTohZy80ZjUrE80twEGb1v0nKnC5HD+IQq1lgiL4HBvgbNHexU
	 FuE8SlV+Kb/D0TPvS/Yoy1XyCGTtf3WAWepvYLOlPNI31E0ftXzRBI6f+nYG6s2+JHPlK
	 mNm0bB7+uPJRYhfz1FstP6QamBlKCP0zDt4r0tDnFkiOs0PSRHowgrrWSpZiZDxRIjvzD
	 Agq6MYVQ46l/BNO3FzBZXJGUzymtQKbqPG6K8YHfuq65oYzLbgRgDeuJiwmXy8Fg/7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO2Bgaag;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CAD606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CAD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WO2Bgaag
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-483d290f398so1240522fac.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214236; x=1797819036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=WO2BgaagsDfO/+vexUH3pm+KhidvVBIkYcf7DfHMVO0S0JQfYWoPrXKqVPMOQ5eHz/
         hoXwH7P4YUTDwSYA6dU3hm7AfHNrL6WIGI/XiomlrlRUfjCVfg/HiK/2BE6uuJsYOQVY
         PnsAbwOeF9kBHaNDoopTzzUGwCaHGbtgGF/Yzah9pkk1NBI5W0wfwQJeLdStOeBhj6rE
         /C47VNKFl0Da7OgcPgGFhiiWPaKl1F4uv1SimZJwHl0HDfP+83+GKmRtQvBF4RSvw6AR
         IYjZkN3GP/ZclhKPeFBMX1PEjEmOSyJKzgHzyTztxm16fCO03oeLgxw4XHpHduyKCvje
         Om2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214236; x=1797819036;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=sh76Hdr0HNWgh94RlYfR1oIKyn0ygWz0tDt38uLRd3gcDMHagIIb7jpyhIk62iYd1P
         1motM9S6ifF9xMM0V/F3hb7aBLDITW44HxDK1LFP4Y0UhydirPBiUb5mJTRnOChYOytv
         CNMB4rMn4icWmRT4juROduMfD0Ms6NHMGLtY4P/ojhta8ZB6nzdYeLdEjYj4GB/n1Gix
         cE3aqAbVb65RuMQiszhSEX75EE1MQYD87mioC30Bbpk9CVi4eIVAytkj7sxr6JTYdHeS
         lhWO4w9LrJy+tKvqXZQQlR+vVKK3s1W0/Kb+xK3JCziyysl+mg/2Nuww/1W7COJwG6zF
         b2Iw==
X-Forwarded-Encrypted: i=1; AL+hErFyry2716zgthQjR6u9CM84VWN3GQd5tG9oUE5rf5NJtGIjiVHX0R9ZZUSVcDLusma2+wWRlKlJaBQ/cVQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+doqYlfh2GV/+M/0QVG7PcsmZ722lhdnbOBtlXlnooVvmh57d0
	fsg+KodmPGe7r8VYM05SvDsVk4H+ePVnjxPz3B2V9V5AE7yPLQkBGcoc
X-Gm-Gg: AZFdTZc+PXU0Xh8B3VMd1klbLx5eFpLKZAYRppbMJKqQmn7ajL8mU/DSohMWVE8cPQM
	9UfYiPQEn4vJ9WyQb2b8hyf/GeBWVI/1elR9J+wOITfWM/zMiIASJ+c40/zwfOM9QJU0jLXhA6L
	g0/XJc/VT36F5zUuIUg7HkPAswLIHsx9+2CEwsBh48g4Jqcc3V7d5k69ZKYIQ1ukQWOsIP6jjKa
	LV6P0OAdyY7G410psRHU7zjal32PYYOPv/TK8cLt0vmFgcxEA8xQYPSr6UOE2LdA/OVqqHfWaaI
	E5bg0LZUxTJ5gqiU633rxwdAuVK/lwSVc0I75PfoEcp3kzf87x/zCOxl87wjCRzAice5Oleok7N
	WuuJw2F4eDCPUyn1ZV1mQtlGPHz2kvIpNZMjuEqSgKuxbM8Zb11Txuv6Y2ZPxwOpuiB/r0HdbBE
	8yfX08WFKkRQUDprZYS8egZopndt4US8HX36w1ngvPdpOfg5lYsH9fdhk/idpMgkZWGJMVK4KFN
	sCX4Gjk55RLNHNejpxbURR8ORkTL+xpyh8Vc5mzVgrBSe64PvWS2TRC4MRr84COonQ++rn8XjwW
	xRgoicSCFXjBPCY3AzJsTnPzMS0FzZbi9oi4m2XsDm+5SOy+T0nDTiUhAGC1dSqLxBoQ/zSaK9G
	DuwQ48OFjtUewAcee88gFMr9NAZ9JQA==
X-Received: by 2002:a05:6870:1b84:b0:4ad:5e50:9ab3 with SMTP id 586e51a60fabf-4fe2aa24442mr6033594fac.21.1797214236471;
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5afad116sm4149385fac.10.2026.12.13.18.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: Re: [PATCH v3 0/9] mailbox: Fix locking, lifetime, refcount, and bounds bugs
Date: Sun, 13 Dec 2026 21:10:32 -0500
Message-ID: <20261214021032.2367687-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
      commit: 9cdb12c0225d
[2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
      commit: 8fe25d747b31
[3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
      commit: d4f6c94319de
[5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
      commit: fa59fd7d2997
[6/9] mailbox: sun6i-msgbox: Use devm for clock and controller registration
      commit: 88bdd31b74e7
[7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
      commit: 41cdea157165
[8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
      commit: 0621adb3ae25
[9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
      commit: 44e07978690b

Best regards,
Jassi
