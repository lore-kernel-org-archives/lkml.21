Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853555;
	b=IweRPlroBQDfaZNt4c3nHdlpf8N0FSyOWRyLKzK6l/A3n2FUljj2ob0hzKDB/fCbREiY
	 5uOmSZ84KjPEBLflbi5UKFtvwojvpkg9NVpfKEGMkHfmXywwIaT+nMnIx1Ya/XmHS50Y1
	 b61z6H57MrwDxlHkYS+pF9TjYsXijznOGOlqXF2WCwEC+bv0SsMP0xHn6qnyCSrnDZIcK
	 kw8Cuvw5f1WRdNiufVRdONfAGWuaELfUDDyNhSyOoQ1e/NMFiw1cmLtZAPcfMMHZ5t/z7
	 MAi3GX8AFcGNr7YvZUbze1sBHvQOT4RAn4yWjyPKTxfqyxlrHzFS4t5P5lYKl0K0FyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x1LN5m3bAaFJi4Hf8DDK0BZw1g39l/2G/OFsxa7sk18=;
	b=brhpjQspPUWpjHZLdZZoE+Qodox1OqJpddYs+/YRDuOfYu+oyvuvrgLEJZhba3mg2Gsp
	 6UAKJRRR7rlPlIl4qmZiaNtC/fBInOLPkFHGy9sb2k57k005vX4dxNISqDDcP6Tsk4eKy
	 QiZNypg36E+Iu3bomAqnqE4EpBGGt97R6vgNWBc2zBPaUi/NA69Ogp7HwENYkNh/GmBWN
	 /8NYQvmB+p7ESprIQyRJlQbJWUBgIXbUz60SV1d7oyge1/ugDDyAa5qXsVHBibtdtu5Tl
	 0SnFARmkXhxC3E67AoECVonDNIf79PwP9grSy/zB40kxHrQeiSkXJWXTIX5FEHd2fnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRUat+cF;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D289E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D289E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRUat+cF
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso929206e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796853553; x=1797458353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1LN5m3bAaFJi4Hf8DDK0BZw1g39l/2G/OFsxa7sk18=;
        b=BRUat+cFmIim8glL4gvfbPF2befLHhsR+vOfU3xJwEhV1wlEj7r5qKbYMsb/ukLvRl
         YpMnv7g7nnXa1LMhNEHTl29ELdCESp1+82D9ACk2WObLZEuh8oQ3ObeR+lWrMa5rF2eq
         ta34PZVsekeaUUHVRb2o4fJLEBHa4XT4V8HDowDPSSKTq033ZLVAPy0mlLPM5htUSR/q
         yBbQGtMZirOOKJQqQArHOGK0Y3sFjToEzJpYPwcLvO40A/87okNhlodqm6klb6BZcsPi
         EkVf4LbIXxCmB7S2NK1ZgFBlKkR36oV/q4VKnF2ZJkpYLQhdVvxFh/IBQkLsGCHgi7oN
         a6tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853553; x=1797458353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1LN5m3bAaFJi4Hf8DDK0BZw1g39l/2G/OFsxa7sk18=;
        b=dnX28zFFRVTK7XrILWyMCodrqE+o/Jzc68X9XaD7X2BmUrfJysxOlcwiAEevi5fesk
         N+p3qFFZLz84+1NiWi0w8ZuRqLdplicskRpmwZeaVlstGb/uIPrwXOcVzG85TCM64+oo
         F5vtFD5RIomTWrOtopU7ENchDpQXywEFTxLM/Bj2X2mIUos9JwPdSLZj3IRVPLmPlGSQ
         pw2FmoTx/evY0IVKJ+ERA/7qs9Rs1DlyEX4zy3XbAsoEYmCserdX3hrAw9MOqTOsbrxz
         qR52eQysiHzX/gqM64toxzGliPc3k4WmIElkUo6xZyHWDL/KfZ9lGQj5v9uHPzAmszDe
         rBBg==
X-Forwarded-Encrypted: i=1; AL+hErHWQqFnh5tPTjUpW+SuO1J8VywBCX6tFVGCXfNTqQ+eh7e40W1c3aGhAra9TopTOr1N4snQQNdF7/qWYAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCzZ7hEWHHWnr0s9zaUi27/xb9iqWPS+dwDWt8YFy7DASBlPGC
	M/XUrHS1bOlIcAmmoZQiOUeufkiq0yX33udUNdqEN9RfDyIB7PF9W7Sg
X-Gm-Gg: AZFdTZdgxMzTgkQftpz158QKS+7ndXPI7QtQqcYvf2JYbfsCL/8vFOJbPMRDcNgZ1GS
	+vY962X0UV23epti3rNwXUjtAJzznYDAEyRN61nPoAH9eQ+SZ1voVUl2fQ5jImIdsXKnO8qfThu
	beP4KhUSgj+UgJr5lmrokch1aIfzLqcaMUBZ5xLS6S9j1L3EFMctN37ykM38pg3m5vN3GsGEYCJ
	lNX+DGlrW70lFvfbbnZzLeZHhi9W0hROMqhCprBxNzbq2pZvh1/DLwLSlxUfD1o4GQt85cAGALZ
	cHw5ylDYSvwOrKHGfh+aIDk3RaVgpHKCMp+q7E5rT7pirQ3vh9vzAWHa8OZ6m4rin2d1ekMV6bk
	VlfZEmkzOGRVB9p5xNw9JdBwWwKDB74JLxaz/xH9Y7gqoDHdWmktxWjrDgZYO7loVXhKos3EMdQ
	7ayfHHotKbPEvwMFnk9YEYsIYYg8BmxwBLviUZPiFU4IPxSDEr7mXHLGYNvaja9olSADaJ7k4vj
	JRPFMTLV0c0dE2odOLNbC19mFl48xsZ42Ytrq6ZJzzEEPiUPrQ1xJ/kHchaHH70Nj0g2S8ZMDuo
	c9keXcufmpK1QOFw7+p/NkQwO34ALSKdExDhmLA5BpAR8BiFDrj7v2xNKkWuZbGpbjAX78p8BDj
	QyLOGu/c0PrVx9UrDO2qvTtGneiywo/Sca+z2mtRqQioRNQNPzZFEw9ri8hrFGbW4WxSPPfEtoH
	7a4JJSY6jFGoZiyNEAfAQIibwbJl4nt7KYOKzuWKyqYVrnbrr6fsJD
X-Received: by 2002:a05:6512:1245:b0:5c3:3b1a:1c9 with SMTP id 2adb3069b0e04-5c3b4bfbecdmr1108650e87.50.1796853552711;
        Wed, 09 Dec 2026 13:59:12 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4468ecdsm806815e87.10.2026.12.09.13.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:59:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel removal
Date: Wed,  9 Dec 2026 23:59:07 +0200
Message-ID: <20261209215907.4143158-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209200535.4083406-1-gabin278@gmail.com>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com> <20261209200535.4083406-1-gabin278@gmail.com>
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

On Wed, Dec 09, 2026 at 10:05:35PM +0200, Andrey Derkach wrote:
> I couldn't test your patch, as that tree doesn't
> have the fastrpc_cb_devices_create() rework it is based on.

I have now. I backported it to 7.3.7 together with the rework it needs
("misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver"), on top of the v7.4 fixes. Two hunks needed
porting by hand: that tree has no fastrpc_remote_heap_release() yet,
and its probe creates the compute-cb devices before it registers the
device nodes.

With it, the oops from my report is gone: the compute-cb devices
survive the ADSP stop and are reused when the channel comes back. The
same test then ran into a separate bug, an exported dma-buf released
after its fastrpc_user and channel were freed, which I've reported in
Loic's thread [1]. With a local fix for that one as well, two ADSP
restarts with invokes in flight pass, FastCV zero-copy works after
them, and the user-PD leak stays fixed (memory flat over four CDSP
runs).

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7

[1] https://lore.kernel.org/all/20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com/

Thanks,
Andrey
