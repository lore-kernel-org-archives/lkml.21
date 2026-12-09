Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847805;
	b=DRZ7PyNuOTkyNuR9qbbfdd9AKq6wfrKJuCjLSMIQUDRCEnrIpvy+OMlGCgvyNz9snbm2
	 dBZVkI22GKQJeJz95Q0M55k2p0Iz7HuuhNNghkgZfUvFFvj2X5jZOTIW3wjIQWz/O69Ye
	 40pU+vSjYsiKnxcisrRq50HwLsFkSJSX3PxH8txOj8cHfFdRydH9ubdtPUy1zQOeICf4S
	 zXxd7AMro/+jHlcWlZRCci6O/UVxjF0j8AA8XtDK9pxEjA55tjq8jP0PoZglxbDjl3CK3
	 67telvuBbcAj/QJjFN3rKT2QguK4kygPZHCXiJNpRlxC56GGhnkhenO31+PIdla4GlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847805;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LGJrieusE27+fpvs1UnLxrtf4PSiMDjNyVPKD+4cM74=;
	b=5GFT9IezsHkab6dTESWNBel6N7YreJIyu+Kr0fO6hV7HPDkaZ9pdkQPGiTY2d6fV9QXG
	 aLRMU2F+Y8KkHc8Fl/JwRJNoZBqFKgjQW9ifGt84zAfZaYyDOfNVrTTA4FZNmpuOut1pA
	 1eg4woc90kpgesZT/RXHBW0a5gT910xmjWHJKFV+VPYvIjIvhYiAZ+O1/oqofmUgQso8m
	 weKFTxEJwTzpKoGZE0Aa6B3dShZ2p3Md4hZ4OEGWGxMYfrYgq1r+x8m5so4IAdBMFIggo
	 Vd2vZrqqDE1eE0I2OVKGtu6LG5PROxaFfZgsUovfyJDeu2+210xDmDX3c+HZkx19XNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QR6ByG5c;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="tqw/VFE0";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F10606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F10606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QR6ByG5c;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tqw/VFE0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796847805;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LGJrieusE27+fpvs1UnLxrtf4PSiMDjNyVPKD+4cM74=;
	b=QR6ByG5cTqh9qHOqh8rr/BRyLr173tBx5oV1i9Y0uk43UZZCqw/ed1TYAVzI72Wf45wvZO
	ZOpTod8RbSr3eFE4kiAOWzJ6qCOrZsGsftIAOjyeYy0HVi3faXy+5NRCCWcl55Nc4QWB6U
	NcIbsAP0YRZlrozRMSb0ZFAjP56eJZc=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-511-ArJPrR7OODis3E-eGw0nHw-1; Wed, 9 Dec 2026 20:23:21 +0000
X-MC-Unique: ArJPrR7OODis3E-eGw0nHw-1
X-Mimecast-MFC-AGG-ID: ArJPrR7OODis3E-eGw0nHw_1796847801
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923c287b30eso25874126d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796847801; x=1797452601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LGJrieusE27+fpvs1UnLxrtf4PSiMDjNyVPKD+4cM74=;
        b=tqw/VFE0pd+uovUGgrfMZPNUAGXYoY5P1ByI4lgTIzUv2ZPwWhYHYXYxJtfXXp6M5U
         E2dmnDHBxst3fU3tSbGK7EbqsJaEMqcPr4/UTGm4/KxDOrqXI2NTOT0KlYAA7fSah2Df
         WkNg5Iy4KIeSFAdu5P4h9cX0unWEUZnt67SAblyDa0IVsneFt4iYi6ne3WX2HcLYrmy4
         PzPrsMHMYNiFI9UHkmm33+YfKODujYTzZWMgN/zlF9Nv+WCNQjwd3x91Z+9N6Oe0c+8i
         Fzg/7VNKSPZaZcLaL+oyqtD669Iehsa/n8sJDyD4xT5pZiw2KyeiO7KLdYfqoIxovl83
         Rg6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847801; x=1797452601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LGJrieusE27+fpvs1UnLxrtf4PSiMDjNyVPKD+4cM74=;
        b=Z0+oKGtJspPxlGRGkmGk+37bP0AN6H6o+5Tl4sGD7/kfShioHllDOo28VtkA+4sTNO
         OXH+dOsn7bSV0WD/MxbIgV2/41ylDO5lbw8swBGPyURgr3dwDWox+F8s0Z+Dt9QNWUgX
         QyOMEbILabW/zpPwSjnFaR1ZFTiZige//oSl8B+DJJ9BFGb+Llco4qbli+7JNSVU4M9P
         qbfv+YIbjgY0PfvTrzdHfyAhkejdX/h5z5P8LdCfsmepe7VO1ZUSfX/7ucu9Dx3PhIdc
         PKS/9/PFnhpWNnkN87Vtjx3fSKh4/h5wEnMf6cBV4w8uNgwU2caaJ29CrciJurqc3hOr
         oEqQ==
X-Forwarded-Encrypted: i=1; AL+hErFp9yeSMwFEBM4JpCee5IUuwUhrbkGyv/wq768caWyTNPOgK5QILMUF93RiHapeBgkWRcrj98kuq247kBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxS+9YKo6bBRduv+l9pjWPoqUJpjj1TB75AK6g+ldJ8KXMWeMr
	3qXGA6Nyia+7ys6FnEZCVroKOpV8ihLe12IId78TwUH5+LVSky8u5C3VskzyNnshFkIwV1nRTtw
	vFnTMam9uwkE+67bIB09GPjf6z05Tc+ZopEVzWG/f4TxiTaylyLn3k6GI3qBedsb53A==
X-Gm-Gg: AZFdTZcb3X33J4bg1LWjvS4Cg9ZcLYq7myYg3zp/yyeExdRDPDwsyI9VsE+G/46o4Kd
	y4GfG9Hdk6I+Z5baovBSRbyuticycTWz9i3MYSgOFVYbq7d5OlU0nd7/YC62CHiphenk2y4plD5
	/l02Uqz35/DGENCzF4JIfTlVXxqS95NTwtmpwzXn5wmOgmNxRNm7MZxWTwsIVWhL3yUPfTLoXik
	DexeqfAqMWAbor5MJZtJ7hBbzfgZtfV75PTQkXxMY6I27TatH0zsyZudiv2tibMOcMCjn1deoiW
	R1Obzg3XS8nhCbZn8Fc6MmRjbbkSTYs/wi/aJmYgkBnrOHH5Ir42pzPUQuGahIG6SmLyxmuXPYy
	/EQasiqhSBk7v8cjZxXkWDMEvNXUsLFDji9oSHMWZpoRts4bYYlRfLW0U940MV0k8vln48n66qi
	NJYB78fSe2Cks0d8KnOIOQbeQOwsbEDiUakpEJFx8cnInuHZEhY8Cx4frn63XqVexohTauRU1Hb
	O5nbAvqtAn1XZrlJ86YewvobSP6QXnhHcrX8kBYJZ3Pv4R0aN5i
X-Received: by 2002:ad4:5c81:0:b0:921:db29:ff0a with SMTP id 6a1803df08f44-923c36eace8mr62221416d6.13.1796847801187;
        Wed, 09 Dec 2026 12:23:21 -0800 (PST)
X-Received: by 2002:ad4:5c81:0:b0:921:db29:ff0a with SMTP id 6a1803df08f44-923c36eace8mr62221006d6.13.1796847800700;
        Wed, 09 Dec 2026 12:23:20 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31a1ba5sm25683866d6.44.2026.12.09.12.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:23:20 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ceph: don't block the monitor dispatch on s_mutex in check_new_map()
Date: Wed,  9 Dec 2026 20:23:17 +0000
Message-Id: <20261209202317.2821065-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-ceph-mdsmap-dispatch-stall-v1-1-a21fbcfb12ac@clyso.com>
References: <20261208-ceph-mdsmap-dispatch-stall-v1-1-a21fbcfb12ac@clyso.com>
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

Hi Xiubo,

Keeping s_mutex out of monitor dispatch makes sense. After
check_new_map() closes the old connection, an OPEN reply already in
handle_session() can set the session back to OPEN. The worker then
skips the reconnect because the session is no longer RESTARTING, even
though it has no connection to the new MDS address. Please don't let
that stale OPEN cancel the reconnect. Keep the rank-state check that
defers reconnect during replay.

A newer map can also change the rank state while the worker is building
the reconnect message. check_new_map() sees RECONNECTING and doesn't
queue another reconnect. If encoding then fails, restoring RESTARTING
doesn't revisit that map. Please retry for that map change if the
session still needs to reconnect, rather than waiting for another one.

Please also preserve the locking from Praneeth's cap-wakeup fix [1].
The worker's ACTIVE path drops s_mutex before wake_up_session_caps(),
but its cap iterator requires the caller to hold s_mutex.

Thanks,
Alex

[1] https://lore.kernel.org/r/20261204184500.1685696-1-praneethb2002@gmail.com
