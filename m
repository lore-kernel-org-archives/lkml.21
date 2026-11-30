Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076201;
	b=aij+zLpG7LzXtR8I7VUJfhmQJRWhyn9cjz0o5RdiiArgtGol9LNgq3rQLMkF3mwXmsiQ
	 HxJxpdx1xJfEwmA0Ij1wWiLmpwKh2FFfjl6fpxqSnUEi9xRkMUGm1ezQBQuOcQRzGdeZT
	 HnfFc6kyfse0K3bhC1XeBy/ua+lMFKsIghqfB66QW8NfXNFLG0jb7YN+xdoBB2lUhOG/9
	 S+cQvc/yKMJnOOF4Ek4DxOdtY0C+WVFv+iT6RkhtWWizmEVtziT/C+1QNNZj+dbUqfuWz
	 nvgAMCZa3qT8QkqFjj5g6pq13c0vhjX80Wv6EowTxgObFql0CxJoXBhmVVegD3t8r4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IQvKeMXBrMOVEHh1BAFHV1VddIiRcUz3S/b2Bs4Nq7U=;
	b=QKPLEyL5Qap4sxwgQllZW5rNj9r7LtrrHBvBHW7I7EallxkSO4UwH2a3mLjieU/gFi4g
	 nwA6R9A3Ztgtc/K3tOWoW6i0e4YGH8CrTWhBiPSVg5WictI6gaTokm9VHfs7Noyh3zJ1B
	 audJ+mRXhh1DhIjS7g88GmI62EECq3vVlXVBRwJmEpugmkd8lD1K9yGkwsd/6CDy+VROP
	 X03odBUae7p1HUZCO2z0GdqZvxqlRqIyXeAMSEkCR7xm7I136oImx2t2GCPAcpa8PM+K2
	 LD8h+0lVXggpsomMf8Kq3QE4VHSOwT/RtRAiY3/r9UMvyghiPZi/Ui9C0y+Q+NKhcYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="JRAakY9/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6843606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6843606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=JRAakY9/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so14973834eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796076200; x=1796681000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQvKeMXBrMOVEHh1BAFHV1VddIiRcUz3S/b2Bs4Nq7U=;
        b=JRAakY9/qfyrtnaaKPurVwEgKNFogpCHaSLxzIJ0ZLYZroRLHpiECE8iBwRxGZT9kW
         FZBF7UOu3hjJPemkA+BWbU0+vrUT/V6VEurKxx39VrXmw32CV2WRR8z15qAsQg7j+MsM
         NlaCGkHL2hgaW74RS+Vb2lv5jksJRgNI2Z4x2h7Wg+7e4FEg91psVgM1ojUOlM74Lw8m
         A9fWYASe7lmDzeO+r2pV5RKAOmknvk6VePF/H8as2UBjVyDnX6G6w4tNCdz/fN5yuE+Q
         apmqV9gxbJHcxZXA+Gi+gjZ/LL03F6r0k3T/Dohyr2kltdM4v4RedODGo3qANkvWg0oW
         zZ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076200; x=1796681000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQvKeMXBrMOVEHh1BAFHV1VddIiRcUz3S/b2Bs4Nq7U=;
        b=o1ToRmnOyUqxUxdqEga49+pT0o72hX0mDqNfKQuvVLedkWoQUj/fmS7NOuiQHWD2HQ
         Q0IQXoGgcpVxCCEAc8tW+x0425tiCMrGISBdor1LT0lxrJmiWPt7TcQhEJ02RMtT1Wsc
         Lwq3LzWfsFN6447QPTFCch3YYZjzeWoDhsxx9dcpG6D19YtiRJpiW2tsm/E9KqpJj580
         BIMw9xfVTUnvR1otllN2nlIlFQqlcVIhpneGUamK06dTcQj6vk8RVl2jn/ayTnHD/+jV
         Li5Ov3nTkSVj2p658orsp6EsyJf7IkNhj14fh3e9CGf8xjh6p5EYQtXYgbefOfAuyf7+
         Jkjw==
X-Forwarded-Encrypted: i=1; AL+hErHkWyZqafti1AlANjMXkiEkdv+uA2YEBMVKZbsewVSh7RYzsoLbfAz1LXbIR1APEV6D5Mn2D05RADoCPUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UGcOWLxJAgK/m68l8OSSr5AObdtkFMCF/3/EV9T3nbZgK3mdw
	cjuvTCTPwc/ePz10CfZanVVYIoDTpdywfkLdJbU41/0w/V1jFbQQcd7aZTCs8MKqiw==
X-Gm-Gg: AZFdTZeSMoofLBg8sfwKNqOaZHs4ed3DvG9rfj9yJridPcsMhbVvbQVGtwo+0MudZO1
	b7whLERodQwsyT0KOKPDeZXZSVqg0pbxhDv5GK6GMJwYovgdkuFIsC7RA5lOHwLb8Zalg0oPqQ3
	zLPAt/VttLqi/jQ3C6LX3H97xtBpd9U9QdKJB5e7mYdi9BSfmdBs31F9jXQ8TgRNOV8KNSZZXwP
	LcjgYaldTot8KEwGBIP8LXCBQYYnwsW+P2I0ZPig7sbfxeIQlebV/IXBEglk76yYQ30n+y5+/gd
	u56wdOO8uNQgMrkr46bV6r7hBliEykjcEXmZFhEro/cpTTXs5IgnSX156kMAqXEPYbXAYE8Id4P
	zCThVdduVccsqjRuTFmZgm2DCw0CpWf0K82HPZLGzSyGQQvuoOnbSq3HNhO9VN5Q3eCBvub9tB2
	koFmbGAggizBNP9CUPEAWsp+lIwU6xWuC1MsOLRl/MpQmuTG/N6FQhwG0mbFzJTWYFX2o8eUc3G
	IRuFXcs737lmrQsjpQ0uzJFmxuhmzU43YucPHXXq0AMyB1IFT1ys1S/btWVlXQbm5XfR0izOxR9
	fIHjVhRjQ2kRaGUXs4ts8GbHZ5kTv4IU85DCBJAHqgNblTNo+6ztqff3tRDD/LNDGa5L
X-Received: by 2002:a05:7301:240a:b0:386:de41:be4e with SMTP id 5a478bee46e88-386de41bf8fmr14778805eec.27.1796076199854;
        Mon, 30 Nov 2026 14:03:19 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm28885641eec.27.2026.11.30.14.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:03:19 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	co+86678873d3803945@bugs.sh,
	co+9a1ebd50dd939705@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] HID: core: release the HID-BPF event buffer on hid_connect()'s no-listeners exit
Date: Mon, 30 Nov 2026 15:03:14 -0700
Message-ID: <20261130220315.659533-2-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130220315.659533-1-xmei5@asu.edu>
References: <20261130220315.659533-1-xmei5@asu.edu>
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

hid_connect() allocates hdev->bpf.device_data in hid_bpf_connect_device(),
but its "device has no listeners" exit returns -ENODEV without freeing it.
hid_hw_start() then only calls ll_driver->stop(), so hid_disconnect(), the
sole caller of hid_bpf_disconnect_device(), never runs.  The stale buffer
and its allocated_data are reused by the next successful probe, since
hid_bpf_allocate_event_data() returns early when device_data is set, and
dispatch_hid_bpf_device_event() copies a full report into it unclamped.
A HID-BPF program with ->hid_rdesc_fixup and ->hid_device_event can do
this: attaching it reprobes with a small, listener-less descriptor (64-byte
buffer leaked), detaching reprobes with the original one, and a 1024-byte
UHID_INPUT2 overflows the buffer:

  BUG: KASAN: slab-out-of-bounds in dispatch_hid_bpf_device_event (drivers/hid/bpf/hid_bpf_dispatch.c:54)
  Write of size 1024 at addr ffff88800a401480 by task exploit/87
  Call Trace:
   ...
   __asan_memcpy (mm/kasan/shadow.c:106 (discriminator 1))
   dispatch_hid_bpf_device_event (drivers/hid/bpf/hid_bpf_dispatch.c:54)
   __hid_input_report (drivers/hid/hid-core.c:2150)
   hid_safe_input_report (drivers/hid/hid-core.c:2227)
   uhid_char_write (drivers/hid/uhid.c:609 drivers/hid/uhid.c:767)
   vfs_write (fs/read_write.c:665)
   ksys_write (fs/read_write.c:719)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  ...
   which belongs to the cache kmalloc-64 of size 64
  ...
  Oops: general protection fault, probably for non-canonical address 0x4847464544434261: ...
  RIP: 0010:__refill_objects_node (mm/slub.c:584 mm/slub.c:597 mm/slub.c:7420)
  Call Trace:
   ...
   __kmalloc_noprof (mm/slub.c:4887 mm/slub.c:5021 mm/slub.c:5530 mm/slub.c:5556)
   __hid_bpf_allocate_data (... drivers/hid/bpf/hid_bpf_dispatch.c:254)
   hid_connect (drivers/hid/hid-core.c:2309)
   hid_hw_start (drivers/hid/hid-core.c:2436 drivers/hid/hid-core.c:2427)
   hid_device_probe (drivers/hid/hid-core.c:2839 drivers/hid/hid-core.c:2878)
   ...
   device_reprobe (drivers/base/bus.c:873 drivers/base/bus.c:907)
   hid_bpf_reg (drivers/hid/bpf/hid_bpf_struct_ops.c:239)
   bpf_struct_ops_map_update_elem (kernel/bpf/bpf_struct_ops.c:925)
   ...
   __sys_bpf (kernel/bpf/syscall.c:6443)
   ...
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Release the buffer on that exit.  hid_bpf_disconnect_device() also clears
device_data, so later paths through hid_disconnect() are unaffected.

Cc: stable@vger.kernel.org
Fixes: 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF programs")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260908202056.698371F00A3A@smtp.kernel.org/
Reported-by: co+86678873d3803945@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/hid/hid-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
index 4a47deb9d833..3f93b0d48537 100644
--- a/drivers/hid/hid-core.c
+++ b/drivers/hid/hid-core.c
@@ -2339,6 +2339,7 @@ int hid_connect(struct hid_device *hdev, unsigned int connect_mask)
 	 * to any other listener. */
 	if (!hdev->claimed && !hdev->driver->raw_event) {
 		hid_err(hdev, "device has no listeners, quitting\n");
+		hid_bpf_disconnect_device(hdev);
 		return -ENODEV;
 	}
 
-- 
2.43.0

