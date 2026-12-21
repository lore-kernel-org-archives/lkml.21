Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897390;
	b=Ggp3hJmUHEZ9F9afgvflQbK3+tAFYV6l27b5z9L2wIPoPlO/HsuZUH+VwO5VYdc63JOM
	 ixJiURe/WAHeXXaBmOQo/qBVExm5I/4pNXM6bghxIAEJql6ocfN4Lpr1RZkorEjiuc5gb
	 I3b1Wf8CutcwsYW/W1jFFYwV1szkb9JNH/NbgE58zvGHiXRkVtNrhYuETL/7XMNCwIDnE
	 iu9vrK/R34TD9XWQjPqlJ8N98F/AaV3U1fxAUtVDgk6nIydY2z2kfBsfcYGBRvRH9+6ah
	 o5W/x11cJDJdgnFQ1ccYPs95CvLmRgGj2OERWFma0t7Y9T8j9Cs6y+DNdGt/tb9CkIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
	b=ewfr8mZW12VWgAe2es0EsCbVQV5kMN+yTsOwVm0SjcMZbMHeMWmEcNs8Bo7RZIqeK5Cc
	 m4mOOU0Ld/ZrIxEyPMgiuj+vfRLQ/k7C8ikZrqR7ONYNl/Z5WSkEfnFSq6QD++Oiiscku
	 i8wdsMsDj+H8V+otGbWimRdOc51uxQZdEluqNOPj3vbPPy+n8loUcZmBOXkDnXRn844mX
	 PHAz7WjDhst5/HQuAkIFcb0EoSGfB6miG3a7ASamcCUDLEytVVPM61c5UV0gN31OsUDrS
	 lLoNVkoW2R9NHcqwj97X3jYZk8arycQh/JGPbEbwTFZreKtD31WXLQq988Y5ibzf44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pVykQ1/0";
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EEC606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EEC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVykQ1/0
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so131335b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897389; x=1798502189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
        b=pVykQ1/07T1+BxZ/0OS7pa9k9WX3SrsXxGmEsm1q17sKQquhF9AUl12DQpNNhZjFKU
         9hulumxOLTnHqxv+T8YH3vhVAHq48uFIEoUoJ0cYlemUvpzheMSv4wPDSTudMT0O+0Wi
         LZYqMPxtrA70+G4bG1TijUFXScD9JAVKRfGlT2oWapoWUEzoFoo/k8EeJeYq0rTCj838
         7LI4F1I/PdXBR8qi4SbJJur14ZlodG1MtTOU/p1Uf0IX3QQlpfMGcTLNY62BXw9/EtXJ
         ADcB/hnalxF8RiGHVhlE0asKkXTRgrdCLsPvVc9co6+q5sT6+QupeeE6JeYeHAu0HeZ/
         HfFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897389; x=1798502189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
        b=DDspPVmBZKU9WMFHzf35t5sKuBg56P/oiPIaROrsoKGn89dXGtG/iqqYlif1mknGDi
         twqHjUoq9T/ObvuAy2oNuQbeGP2V8XPjfKS90OIqAeWvk00lefFoahn0XOrth7Sa+39Q
         NO1vAw6JPQlVo21SK6V8Nj+A7+8ZO/jcGrdMTl3bGtAoKRbSPS4AbvwJXHr+AR87EVMi
         GN/nJRedE+nGKIfA+rjf+4Djgc/BtlwnGfAV1UVuzQOj653tFeKVLKcp/vneGK3+hq7v
         zG11DvdmG4KpihVZAGSnIvNj/3ccMGH0hTrh5iqpYhgH4BsByE2GR6OE0HKN/B6dJWcS
         aXdQ==
X-Forwarded-Encrypted: i=1; AL+hErFSsGoYaLSvgppNO7perfKAGju5rJ1cQeY1Kuy0F0p99T6OMAnZVE87zKjskBL0Zh3FmxOBDjuOY8NqxJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg4TUxMuHYrKUbR8oY+ytuoaWr2zX05bZmvGTZHJ6a/SmIoNnO
	QnUDlabua4HhonnYE5yooRD9CYvowitvwk0jn1zikthMumM9stmZUG6m
X-Gm-Gg: AZFdTZfJHLIyTnOlRzDn90tyMeWXL6j+MlITYZP8PKappd6ZOAExmcs2Niy/FS9LmBz
	s2AS+FkpN7WaSITIKN6B1LMMPHehNteO8jSyhgBs1D73xH8CY4VPch9Qi0ewtQMdU+JcbXnfQxs
	nT9NqtNDJoujInxc3g/HiMftrMOKQ3vhnn3bZCYd61BeLnHRFqHbEwlWDWY3q+V0/1UubKOiaqp
	un1pLmnlGBzyiHFK4zpqi4zwhj4kPJRB6Ug0WAT/3zfN6LRXBrRnwNxQryoJdPDXthb26Cd8+Mt
	+OVXvS6gpgGAFd1f6Xo6PeZCkyN3Y3W8QrJwVI2g3ztUdv2gGwgld2pwgawfdWCYmCOO45nZzXm
	0OUPnnHChfEDUJXbVt7Ay+Qn9dsSo23r5TAc4yyDAxNjhyU1upqmqMsyK997hacFZAH9sF/c6kZ
	Fw4Jy6pSt+UtgGzLgk2Xn14+9yZWOQ7DR173MpMRb/xHpKQ5ETsFQBVvA8Mv7yr7d4wBqnwYmjk
	Mx7pIVYiTzHv8tCsjbH2edH9EW9sho4iSifjxDDnyN0sd+sGzkf9NW86Zj1Tb/pjFVJs1VDZavM
	k6n8brL6uDqthwjFO9+G2ndEDCrbzzrE9EU5LMazvvdichrER/nM0hQ+ttThwh88YlWrxLv+oBP
	5T9TS1G6548zDDUON7fQI26ujI9Upo0tajFZtEJI=
X-Received: by 2002:a05:6808:2209:b0:57f:d85:2393 with SMTP id 5614622812f47-5899a08c60emr387747b6e.8.1797897389213;
        Mon, 21 Dec 2026 15:56:29 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664aad72sm5898940b6e.8.2026.12.21.15.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:28 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Ahmed Zaki <ahmed.zaki@intel.com>,
	Marcin Szycik <marcin.szycik@linux.intel.com>,
	Simon Horman <horms@kernel.org>,
	Sridhar Samudrala <sridhar.samudrala@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter limit is reached
Date: Mon, 21 Dec 2026 23:56:25 +0000
Message-ID: <20261221235625.1020881-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

iavf_add_cls_u32() allocates a struct iavf_fdir_fltr and passes it to
iavf_fdir_add_fltr(), which takes ownership only when it links the
filter into adapter->fdir_list_head. When the flow director limit
(IAVF_MAX_FDIR_FILTERS, shared with the ethtool ntuple rules) is
reached, it returns -ENOSPC without taking the filter, and
iavf_add_cls_u32() returns that error without freeing it. Every further
u32 offload request on that VF leaks one filter. Without skip_sw the tc
command still succeeds, because cls_u32 then keeps the filter in
software, so tc reports no error and only the driver's "Unable to add
Flow Director filter" log line shows that something happened.

Free the filter on the existing free_alloc path when
iavf_fdir_add_fltr() fails, as iavf_add_fdir_ethtool() does.

This was found with an experimental script that looks for functions
that return the result of their last call directly although an earlier
failure path in the same function frees something. We wrote it for a
research project that turns review feedback on earlier kernel patches
into search rules. The hit was then checked by an AI code review agent,
and I confirmed it by reading the code.

I have no VF to test on. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that builds a struct
iavf_adapter by hand and calls the unmodified iavf_setup_tc_block_cb(),
the callback cls_u32 invokes, with TC_CLSU32_REPLACE_KNODE requests (one
IPv4 destination key, drop action). After 128 accepted requests, 8 more
were sent and logged one by one, and then 20000 more; all returned
-ENOSPC. Without this patch none of these filters was freed (2792 bytes
each, from kmalloc-4k): over the 20000 requests kmalloc-4k grew from 288
to 20288 active objects and SUnreclaim from 11692 kB to 91772 kB. With
this patch each one was freed before the call returned, and kmalloc-4k
stayed at 280 active objects. Not tested on real hardware; there the
path should be reached with hw-tc-offload on and more than 128 "tc
filter add dev $VF ingress protocol ip u32 match ... skip_sw action
drop" commands.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 623122ac1c40 ("iavf: add support for offloading tc U32 cls filters")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/ethernet/intel/iavf/iavf_main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
index 4de3ea8525b3..e5b01927d435 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_main.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
@@ -4344,7 +4344,11 @@ static int iavf_add_cls_u32(struct iavf_adapter *adapter,
 
 	fltr->vc_add_msg.vsi_id = adapter->vsi.id;
 	fltr->cls_u32_handle = cls_u32->knode.handle;
-	return iavf_fdir_add_fltr(adapter, fltr);
+	status = iavf_fdir_add_fltr(adapter, fltr);
+	if (status)
+		goto free_alloc;
+
+	return 0;
 
 free_alloc:
 	kfree(fltr);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

