Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280729;
	b=qomoKOaS1Ugsx6c4IQq9InpycwTllQv2fNUaOpIKYkHCD6C9vAylkQ/UfqLEnAjWk278
	 QgtQfJJRl1op6dxQColdn0iRfoPRg3ImYncP+0fC0h64k/J6ChITo8pFQ8CWtfb0ECe/4
	 +ApcoduuyNZSkhHeXIisBd1wQ/EVwcKOJ+z21A4N7ZhDpXCy7pyg91cfq7R/wNIdLtrCk
	 TMgSwfxnLp4Br1NC+1h1riRHThl0mpzZUcArpYaJzJQC2CRg8BLgcLWsezDIz4OiRAqH0
	 3lCoJcGWO1TrdjtfEeA7T3rZWtlUJNYQ64pLTW29VeuZQg5Vb8WO3Nj5bC3N+wKYZ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uKKzoioia91b75MzRukFDLUAeXHIx3FeGbJ2vzoL4vw=;
	b=knPzlR3R3NsKs8fY2qFEfG5eLyHeiGpomKSfsNHmb53VENru+jwTP11jwqwzqf2Yufuj
	 bCiMduf0hXeez/d0IeDsqHyza9QTXlNR+TBW0IS/CFORQ5z2WcM61/zDb/Jle/jb4/jrq
	 1T2FHObWLJl/Z/Mvy/QqDmPge4/0YLXyeqTrTTzHiYxaFQcVlua1mNXqy+LinAiUyUBUp
	 ax/pqD8u2UqSsHkLjVT09u/mBAyVTXd48/1xAI/L7O3WCDQj9zrjHwPDDXnvZR8zjn1ZM
	 P3cYEZ5PKl8d+LIuQCcv4OLXfwrVq1/7a19xAZ0gtZg0thwdrZORk0cDZ+7ReQ9xNCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pL+aR/W1";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACBD606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pL+aR/W1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so635435e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280727; x=1797885527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uKKzoioia91b75MzRukFDLUAeXHIx3FeGbJ2vzoL4vw=;
        b=pL+aR/W1yir5/IQXIWPLTKmYDkAqADuUTlWCmkDK2ZCYsKjiPLF6tQIvPuqjTjdO1j
         7hifQ4kxfhB0pqxG7pON9BZo2WFQH/9WkN7kKwj2xopp8mgeNysrfRB/EihWRwrjyEbb
         iMfuMWHmv7z/01Mprrlts+a9kc3ttNEImAD00W5I39pCVfveSm4RQFO93X8SKOnTbSrK
         +V5sVbVV94tPjrAvluUe7E+1+iCWgNlfl6rRmc2E804/G9Gic8ZXiZU9Tj4qdQH1ypGH
         5u1f5uBwknzWzhlNYIU/LikdOCV+v/6QYPVgMrHdpJFe0TUIjhKRShvpHgpDkub0Bg0z
         lPow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280727; x=1797885527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKKzoioia91b75MzRukFDLUAeXHIx3FeGbJ2vzoL4vw=;
        b=uFsZW1dN5/oy47JMGd3kuhayNMXVPUOVUupvrzSwlcth0T3m+s2YHexAaCACHb03hK
         SfSvdEze0OkZAKRaq9R2QZ380zAJZB5AA+YRChPSiJVxH63ygupGeoBtZxzB4WMdvS42
         bUSA+5k20N+hdIZ/4h428ZFefwYdpnt5hPoC0TKsL9EJCh9ZdnRp9x/m7oNWEugBue2M
         qJAD+ubE4i/+wL7Fm25Y/ZJwFx4DRAaGPvSpWoGe30H4Gnl7lK2ynLmfCwVYav4RB7v7
         7G0Bj8cJ/TGDVNf+ditQGOg32Euz2rC0YUFfcK46sz7esy7Mtg15TUT8S0QgADn9WthD
         wlgg==
X-Forwarded-Encrypted: i=1; AL+hErG98bIPYFZaVndFz+/z2lUcv0tGrlUWt1iIL0L8lROL+vCxnKX+qw7UVZq4hXPsOfnjfvcsAnoZnSuAQ48=@vger.kernel.org
X-Gm-Message-State: APuU4Z8363dDzi+KVkVInkCFD9LNhiGa5/IKU/VRlhDJORtP89ItfIpz
	rqmb6QaPOZRwFAHVA0B8UV6+Irq8UMbq/HXo0T/++IR0c2gRyHWBJlJz
X-Gm-Gg: AZFdTZeTKp3I0SEXn5PJ39mZGDFL7+KH2dV2DBatnf+eqtXSjLtiIQhnyS6Mc843INu
	cVeLJG9jLuINjCGdbh3fdi05czRY2QlVGDo7RKdHr2TDbmlH22QQVZhPvUCffl9OXA1FfsBqPrs
	Mkg1JNmVCvMEXzNZh+E3rHpmF9IDdvYCbgZVSKB21XzblB5RO+E/Pp1igrhuGkkUo4KLdC/aBHj
	mI4VEEhnsuFCoqJLJQlQz39bBW7eO9PY3zf328nnj0VJkHtXajMTNX6FPYpNzLSpFc/SEQ1kRhL
	6DD01P8nA4Pcj4ELQRY15tBzq/OODONvte1vGVwAQ9fctPKyY0njcbwrO9dse2tx7g5YQJkEOuq
	ydPzx1UISRzUi1qpZxN9/Sv3ydQG7EdfHcL5vpwmH9CsloneZN38HxpQzMlFNEw29TGmaPnZ9Jo
	JjiSh2qOJTl2ZBLioAmv5oxtL8MV4zm3iDDhO/ky2UcCNOtCLOCughYKdGQQ35JsF2H8cejzmMO
	6a0RVfgReYqONOXiZ526n6nN6oae4MTCFUCV6rYiJh4/7UxnbXAGhtNRV2wjIE8r6SK7tBhYjQ/
	j06dBXkcgRGCICOxKUJEb+QC6VhEgcnp+Sc=
X-Received: by 2002:a05:600c:3b9c:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc368b2c7cmr154040075e9.32.1797280727079;
        Mon, 14 Dec 2026 12:38:47 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:e717:f228:b901:d540])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm23552045e9.8.2026.12.14.12.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:38:46 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	JiaJia <physicalmtea@gmail.com>
Cc: Amit Shah <amit@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
Date: Mon, 14 Dec 2026 21:38:39 +0100
Message-ID: <20261214203840.863456-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209094722-mutt-send-email-mst@kernel.org>
References: <20260416233753.134082-1-physicalmtea@gmail.com> <20261209094722-mutt-send-email-mst@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 09, 2026 at 09:47:55AM -0500, Michael S. Tsirkin wrote:=0D
> Seems way too intrusive. No simpler way to handle this?=0D
=0D
FWIW the same stale port->out_vq is reachable from a simpler trigger=0D
than a failed restore, with no fault injection: unbind virtio_console=0D
(or hot-unplug the device) while a port fd is held open, then splice()=0D
to that fd. virtcons_remove() -> remove_vqs() frees the vqs; the open=0D
fd keeps struct port alive through its kref, but port->out_vq is left=0D
dangling, and port_fops_splice_write() dereferences it in=0D
is_rproc_serial(port->out_vq->vdev).=0D
=0D
KASAN, v7.4-rc1, x86-64, CONFIG_REMOTEPROC=3Dy (without it=0D
is_rproc_serial() short-circuits before the deref). The reproducer=0D
opens a port, unbinds the driver with the fd held open, then splices=0D
to it:=0D
=0D
  BUG: KASAN: slab-use-after-free in port_fops_splice_write+0x431/0x480=0D
  Read of size 8 at addr ffff8880028c8220 by task repro/70=0D
=0D
  Call Trace:=0D
   port_fops_splice_write+0x431/0x480=0D
   do_splice+0x8b8/0x1e90=0D
   __x64_sys_splice+0x146/0x200=0D
   do_syscall_64+0xda/0x4b0=0D
=0D
  Allocated by task 1:=0D
   __vring_new_virtqueue_split ... setup_vq ... init_vqs=0D
   virtcons_probe=0D
=0D
  Freed by task 70:=0D
   kfree ... vp_del_vqs ... remove_vqs=0D
   virtcons_remove=0D
   virtio_dev_remove=0D
   device_release_driver_internal=0D
   unbind_store=0D
=0D
remove_vqs() is the common teardown for both your restore path=0D
(virtcons_freeze -> remove_vqs) and this unplug path (virtcons_remove=0D
-> remove_vqs), so nulling the vq pointers there, as you do, covers=0D
this case too.=0D
=0D
On "simpler": you have already made wait_port_writable() the gate, with=0D
=0D
	if (!port->guest_connected || !port->out_vq)=0D
		return -ENODEV;=0D
=0D
and both the write and splice paths call it. The only reason=0D
splice_write still needs its own=0D
=0D
	if (!port->portdev || !port->out_vq)=0D
		return -ENODEV;=0D
=0D
is that it dereferences port->out_vq in is_rproc_serial() at the top of=0D
the function, before it calls wait_port_writable(). Moving that=0D
is_rproc_serial() check down to after wait_port_writable() -- where the=0D
write path already sits -- makes the dedicated splice guard redundant,=0D
and it can go.=0D
=0D
That is just the one guard, though. splice_write is the only caller=0D
that touches a queue before calling wait_port_writable(); the read,=0D
control and hvc-console paths don't go through it.=0D
=0D
Conversely, one part of the nulling earns its keep beyond guarding=0D
reads: NULLing portdev->in_vqs/out_vqs also closes a latent=0D
double-free. On a failed restore init_vqs() frees those arrays in its=0D
error path, and a later unbind frees them again in remove_vqs();=0D
today neither path clears the pointer, so the second kfree() is a=0D
double-free.=0D
=0D
Having reviewed the whole patch in detail, my own view is that this=0D
breadth is necessary rather than excessive: it is one fix against a=0D
wide, staged teardown surface, not several changes bundled, so I would=0D
not hold it up as too intrusive. Also, any attempt to simplify, like by=0D
using a single flag, simply ended up being more complicated.=0D
=0D
I can post the full reproducer (a ~40-line program + initramfs) and=0D
test whatever shape you settle on.=0D
=0D
Thanks,=0D
Stjepan=0D
