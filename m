Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402204;
	b=xnid2G1+ggriLtofU4+7AzYkBcWS/VgZ/N2hyEV0gOy/gygE4EW+NiIHxDr0dn90OLPC
	 6FIKv/5RVIcM5DE+CWBCHTA5tMBiljqOJ2qnqt7XcZq8rg+g5Irw+0EuomOrKg67eWkU8
	 EPs8ax6kOY+V+u+6+9hlGNsb9cGcnAh/phqRcd8+6Ggj2bU0N6gpsRVRQm9z7fzI3UQnQ
	 k1aH8/DLLKW17+iClir9luNnkUklUe/g4PRTXBqhE1Rpj3Uuiv6Ns4xDOEBeahE0I7Yp0
	 fqMMfaz+wk3bo+JZSEuTKYrJ2F0h15z8k13vIEbfK0rc3uIIt4X+SE5nmMg6x62W8/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
	b=yjNQFOq/Y+gSq+aJ5tvl60nvadWuJ3Mm/m5GwrsV18MF4j76dZeA9KB7zxoTAjBXusjA
	 z5CVcfzoe2NQqgwAOHcQ1z0yU1I1Ch29iOZSCvEccgKvVwpz6RBCHoJcZOyW/LYn8r3gY
	 +EyiHsiiNIuvQd7iw/G54/vIqVBqomXAllB05+J5kg6EkEzjYRq55oETF7tnX6O1i7EUN
	 +aH9sdW4GwMqGwCVzQp4f2VMYezjOlgA1KeSgh7akWDCGP6epLJ7Xjp3ZIm/SIKvjviCz
	 9q3EYrZBsw3NaC3JLsLGNKVwuyvqkjWJQf8KMkyzkq5oHHSNY9DMTPif1K37wjLdPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=WFgmU52I;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C78606A329
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C78606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=WFgmU52I
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-924840cd914so40819676d6.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798402202; x=1799007002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
        b=WFgmU52IjeZm5/0Jr5iyAPm8GzWTm+z1D5GKDh5K+0zc1YSNTaCkmk6afG7ucqSkBR
         5c6yD0/ww++hJSBBqlDlwKMMBG7wu7Mjo/A7yPSy6TfU3TtWjH/NNhGzjkhtXnVuL6QO
         1Aj0EFXU7fqPtBW9kjQvv+m6W/8NhLaWupe+gmxwMtl8mQcX0jKMGIgM1lA5kzGbma7I
         JDBPCxPcQfYyXyap6NMim7pBYTQ3uOg+zsQQXyKoYzkbAUyveK7FJ7KOpq70n6nhSiOu
         4euq+fYkp1yhfPr7yOwBJ7Qr6tlOsyamqhFP2VAPpfv8sYQ+jwAmpzqoWA5oW5KWhEcC
         oGwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402202; x=1799007002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AN7g0R1VRJTQu/dkVRzwMlazBtJ7V7LMIPr/vADH0Hs=;
        b=mqbwQZExcz+oSquDYxuw/YjqJZtiHmbCVDh0/hVAFKtUL2dwJRjSXLeKcPpGFlGpK5
         zTFTK+6FSDSCrwPi9cab0oSt5F7/+dt3zkvDe0/r9feJxXLkGuiRWlf6DDkb9+I+uH7M
         5/O/NxsMtC2IFwI/KOEMxS3Pi3cJtXvZm3lZMuPpbg4sR1MiOSh4i1vv3bht0IARkNSm
         O2GxQkBlJsB7JUrwFjPBbUDJSEnUqi/n+RTQjaSyCgg5pcfT7OkSIr7PXxI5OUV6hMSM
         6LiKoRbndf64f40lPMWF0Yv0eK+KFMv8R73UNoA7FdwQ7u7otr1jKiPuPymWx1Y36O2w
         1zUw==
X-Forwarded-Encrypted: i=1; AL+hErGKL13d4I6e6yzirmbrQVWPCPNojJ1n0s3S+enOAt48+yPe4eB9TAfrUoldZu4bUyP0mMn1XKGaTNy92zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHd0Wrf8RyrLkEtDU/8hhUHQ+sdy7Yyuio0YHF7H6N113N9ien
	AtiW1TD9u8nYgeRGzhMt35VltFtzm2msnl8pWt/rR+FuGnAcpz9ifwOVesft+R2k87PUssIinmU
	8YZTwAOc=
X-Gm-Gg: AZFdTZeqlD57XyBbrIu+J2q7wqeIy/mc6hT6iHz03nHVfjeM2iA7aiuHU8MoAhTZB1j
	QQii955Jb3vjQ8M03zsQe5J9UDYCBQvSbirkTqbZJn/YXKir87NX4UsavdwhRjI0vcc1NMkmFld
	BbIvA+aDnsVW+udqFrC8JfJ5zQKykokqFCVcXyZoSYj8xd6iLDPYWAWcr4p+Lqh8f6Xb35q0iFV
	d4YveloCoi4AOWcHKmQeweqPd0FL9BMeVtzFhYxw/Ks/sgqF3RKc3vX0jIMr0goEWqfLQjcr5Et
	X5Ne/vzd8u/Jzyi0JggX1ElX+R8P5S1Wfuazb32+T1pQ+L1NFw0yPmhVQTFjtNCGtlqcZeXgEiX
	6oi9IRZkIfUaW4UXG+f6DFq/OsuiBAe2KDsK22Ucu+eEVKjtSU4L9tEqKwYGvxucnvXvsRPHPrD
	xEg3Zjm/YLqJ0XQS4URoZIjSITt3b/oaPXi20yq0tw7/RftvSzXgAof/f1xbXkoMkB5xGdRMARi
	55r56XIXdwBq8cOwU2hLGf1T8HhFmwdooHkki2rQZwga0AyFz101Ya6IkpnbvTn2BnC8EQuRLF0
	unl5+LG8KxSFK9kfnoVksoFkdjodcFV91INdTTqt5vVoGWKU4/c8IOFOD+jI7RZRdzjGzEpzjdL
	wVVIo+MTyU/Fog5zRwaR7/A==
X-Received: by 2002:ad4:5dc2:0:b0:926:52aa:4b1b with SMTP id 6a1803df08f44-92652aa4bdcmr252109216d6.15.1798402202631;
        Sun, 27 Dec 2026 12:10:02 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:604c:cacf:e580:f13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92482a5bc04sm195304316d6.16.2026.12.27.12.10.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:10:02 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] vringh: bound indirect descriptors walked per request
Date: Sun, 27 Dec 2026 15:10:01 -0500
Message-ID: <20261227201001.8912-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

__vringh_iov() walks an indirect table and adds each buffer to an iovec
array, which doubles in size whenever it fills up. The walk stops with
-ELOOP after as many descriptors as the table claims to have, and the
guest sets that number.

A guest can queue one request with an indirect table that claims to be
huge, and set NEXT with next = 0 on the table's first descriptor so it
points back to itself. __vringh_iov() then adds that buffer again and
again. Each iovec is 16 bytes, so an array of 262144 is 4MB, which is
KMALLOC_MAX_SIZE with 4K pages. The next doubling asks for 8MB, so the
allocation fails with a warning. With panic_on_warn=1, the host panics.

I used a table that claims 300000 descriptors, but any number over 262144
reaches the doubling that fails. I ran it with vdpa_sim_net. The loop is
in __vringh_iov(), so other users of vringh go through it too. mlx5_vdpa
reads its control virtqueue with the same vringh_getdesc_iotlb() call,
but I haven't tested it.

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140, CPU#7: vDPA sim worker/398
  Call trace:
   ___kmalloc_large_node+0x120/0x140 (P)
   __kmalloc_node_track_caller_noprof+0x348/0x458
   krealloc_node_align_noprof+0x19c/0x360
   __vringh_iov+0x854/0xb84
   vringh_getdesc_iotlb+0x394/0x778
   vdpasim_net_work+0x36c/0xd94
   vdpasim_work_fn+0x78/0x170
   kthread_worker_fn+0x21c/0x438
   kthread+0x36c/0x41c
   ret_from_fork+0x10/0x20

Return -E2BIG for a table that claims more than 65536 descriptors, and
for a request that walks more than 65536 indirect descriptors in total.
The next field is 16 bits, so a chain can't reach more than 65536
different descriptors in one table, and vhost's get_indirect() already
rejects longer tables for that reason. The total is needed because a
descriptor with both INDIRECT and NEXT set lets one request use several
tables, which together could still grow the array past 4MB.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
Claude Opus 5.6; I reviewed both of them.

Fixes: dbd29e075228 ("vringh: Fix loop descriptors check in the indirect cases")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: rewrite the changelog to answer Michael's questions. No code change.
v2: add the size check in move_to_indirect(), check for a loop before the
total, and correct Fixes, as Sashiko's review raised.

Tested on mainline a3e4404bbb72 in arm64 QEMU with vdpa_sim_net: with
panic_on_warn=1, the 300000-entry loop panicked before and didn't after.

A reproducer is available on request.

v2: https://lore.kernel.org/r/20261225170137.6331-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261211142521.94281-1-bugs@stellman-greene.com

 drivers/vhost/vringh.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/vhost/vringh.c b/drivers/vhost/vringh.c
index 5094715dd8bc..aaf9d48a9582 100644
--- a/drivers/vhost/vringh.c
+++ b/drivers/vhost/vringh.c
@@ -202,6 +202,10 @@ static int move_to_indirect(const struct vringh *vrh,
 		vringh_bad("Invalid indirect len %u", desc->len);
 		return -EINVAL;
 	}
+	if (unlikely(len > (USHRT_MAX + 1) * sizeof(*desc))) {
+		vringh_bad("Indirect buffer length too big: %u", len);
+		return -E2BIG;
+	}
 
 	/* We will check this when we follow it! */
 	if (desc->flags & cpu_to_vringh16(vrh, VRING_DESC_F_NEXT))
@@ -303,6 +307,7 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			 void *dst, const void *src, size_t len))
 {
 	int err, count = 0, indirect_count = 0, up_next, desc_max;
+	unsigned int indirect_total = 0;
 	struct vring_desc desc, *descs;
 	struct vringh_range range = { -1ULL, 0 }, slowrange;
 	bool slow = false;
@@ -344,6 +349,11 @@ __vringh_iov(struct vringh *vrh, u16 i,
 			err = -ELOOP;
 			goto fail;
 		}
+		if (up_next != -1 && unlikely(++indirect_total > USHRT_MAX + 1)) {
+			vringh_bad("Too many indirect descriptors in %p", descs);
+			err = -E2BIG;
+			goto fail;
+		}
 
 		if (unlikely(desc.flags &
 			     cpu_to_vringh16(vrh, VRING_DESC_F_INDIRECT))) {
-- 
2.53.0

