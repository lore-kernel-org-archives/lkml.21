Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452589;
	b=fAvmbL6SZBiSppbg9oS8QmC+ZyNq3NWB5BOc+fSbRV6BZo41Rmt1N9O05JhBPyYY4Uwd
	 eORJZoqoE+HOO/zT4f2LWKETYbO+vE7DrW2rDtTDFSgYKk1fuayhFtAW1+OFeNxxYEBid
	 h0eVYKeIE8y0XMFRjjcmqdvj0jbz+y9/O8fPfbbw2HpX7E4aQyMonCIFsO7PTPHhyzv9C
	 AwCthBaplHzlKDEnHJ3Yw8LgT5ZACxpSlt5JadQqzAmDAeVok1NemY8hSm5wJ74gSa504
	 OrNfrLCF0SHGSK9sHbzHHFpzDnkfTna7gdqMyRLXI6d2x2ETvvXsfRRDLhDCZXHiMFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUk6LzucK0wpEz1HMEJA9gXbc7lPOhUu7QsTnZ1QmBs=;
	b=N9CerwXis5rR8MlmBbo04QM1cVUVOI57eUZsQM4R6AMA3AU1sFKAieVOBF+2VeVpbOvi
	 jeXLxXOLht4yrYNcQ5C4WPff3kgmyYybrpm8T9+6tv+GniLU8ET0YzslVBu/2jSutNFUm
	 mc5z9/8a03HMSh8qNslmyfFr3/3NCHn3XY2UBEde17Noml2BDmh8kOWgka8RTPaLBv06M
	 F7IWrg15QNxD9nwxJkIOLrn4GvadYOilTFJtz/1eYwZ56IVMDBr8c+3TuKJp2WiNfR0PI
	 K++/o0ym7whOBG31M3ZZ4FqkAeU+HISkbwCLLjsxHiRMNL/wsszG3cJ3Qo4QHjSA3Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUS6M4rh;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AB4606A33B
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AB4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUS6M4rh
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so11467c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452588; x=1797057388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUk6LzucK0wpEz1HMEJA9gXbc7lPOhUu7QsTnZ1QmBs=;
        b=YUS6M4rh3P/N7v0ySlOO+Y0chL8+sVJfosvMtqgt5oZ1CAc/265SO/pEltvoU6AVCQ
         ZlTIXyWE/AHwx2nc3LeSmHNGDixiNxVX3VjBBBHEKE2LmZ78wJLJ0colAboJYv78+uU2
         AxgZYRlSgLP/DEJGNtdFACS8nshsIAhxNcbGxSSup8IgPF1Cj3xmYZvCRRng7ZfOGPd6
         Dro8CqHHYbbS0/0EBhXlD9sw7+z1ZVD7xm9X9412xdch9PvKrKPX8NgabkrulKgUmbcZ
         +mmUUOlqCoLzbisvHNc2f3/MW6+rEgCN7dZPvCLsDpojJseXovKCB6DGnshnCUsbl16i
         o+pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452588; x=1797057388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUk6LzucK0wpEz1HMEJA9gXbc7lPOhUu7QsTnZ1QmBs=;
        b=cdERSL9yt38RDe/XsZ45K30/o+T6iDCwEVaDyUuJxnRgYRcFqHLwbMwn4lofOznQiD
         3zhqGXicE9IwZ5gjdHIMCFBU3s7TFrN1soJRE71iZ7Vvr2cmmjUsF6y1A3zlEeshsy65
         CDGmvRL1AsIq3RpfVscQ8SPyEK7RNIbxm4Bar8527lF6SLGoujTp+v01qRMdnHZ7exUd
         cUY+D1Wp6P61RcAb3Qal5ad8y7QZtUnhiNPe6WphnX3MxTyo6TdgQWF4co49I02xmutr
         zMjC+qKlvcNeRarTKik7w/L804a//705o6rxMF/9hQSKVHiPRoFZyP1fa3Bs19lwdDxR
         rjyw==
X-Forwarded-Encrypted: i=1; AL+hErHeOdg3c8EoMeEoU/h/gg1G2m8clA7QKfyPZ4FYfgS5XwaA1KutrvHeSA2fGcI0Y5HcZLc0Ti6omjxI3+4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OebYOUuzdpmT3ROGfIaHiSiVT8+OT3p9GoZZiSZoA+EU904tS
	b1iXsRjaEAAarvkkI27RqRgjd4O8dtPrdBsusYdMr/YU4Ec6HYgP8u0o
X-Gm-Gg: AZFdTZdhZ2XbkCrirk823hexrEBaMO4sQ6lZaoEcX8JD+4EO9UO95+5CdR3d7cYPM/Q
	sOOAXsxKdI0loE8YOmzti699xtnH6ZuDumfv42Zm4Du9grbTgRrnOmoXXPJaQz6uWywaQPjnrSw
	8roIGoc8iPV/u24mhpZiS6nRz+3hEyx5VmgBWOKlDQkklD4/fg4s1dzcAQ025owqvR7kAsfvP6R
	HEKTZxLvQIvV0P/NHNyX5jl9P6gD079jfFnt19Wsk4ku5HGOLmGL9J+jXxRdqvQNzNDEyz+MH2P
	IKMvcJm1j+Z1+nH+OTY2We+3b2IqWkmpiyIQTPux7tTjnjSE4m76svRce+O6+flcMlROL9w9zUK
	k3RgUhGWbaaWCwT+j9x1xHGOgkrHnsJCesWry5qFd/5zCN1+hm5puzVCXG9Fzu2cf85L68Wlix2
	mcbVRQBMzIHwO7IQVU0k9pwDAzyqaJZnFBdT7KAE2KsEdMEKhy/YZlkCws/y9kVOBWZhedyRcwn
	gMHapSfOyCV4zw8H5ouL9cOj+aGyhMAqo7nWJZGtf05bU/0/kzZXQ4iP2VE6sEsg5aD20zdb/Vy
	mfIOKHJK0m6Vai8s8L3W+bay9099IpU8rKLbpn88uGt0yf2KlwUw7G3Q8Bjf806Zlp0=
X-Received: by 2002:a05:7022:b162:10b0:1a2:2da2:b278 with SMTP id a92af1059eb24-1b5d70f6af1mr4194043c88.14.1796452588385;
        Fri, 04 Dec 2026 22:36:28 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642f101sm13623915c88.5.2026.12.04.22.36.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:36:28 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: btintel: hold req_lock when triggering coredump
Date: Fri,  4 Dec 2026 22:36:10 -0800
Message-Id: <20261205063610.2523018-3-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261205063610.2523018-1-praneethb2002@gmail.com>
References: <20261205063610.2523018-1-praneethb2002@gmail.com>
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

btintel_coredump() calls __hci_cmd_sync() while running from the
devcoredump sysfs store, which only holds the device lock. The
__hci_cmd_sync() contract requires hdev->req_lock. Without it the
coredump trigger command shares hdev->req_status and hdev->req_rsp with
the cmd_sync work.

A management command issued through MGMT_OP_HCI_CMD_SYNC runs in that
work with req_lock held. If both callers are in flight, a single
completion stores one skb in hdev->req_rsp and wakes both waiters. Each
can read that skb before the other clears the pointer. One path frees it
and the other frees it again, a use-after-free followed by a double
free.

The coredump sysfs file is only writable by root, so the exposure is
limited. I found no path in btusb that takes req_lock before the device
lock, so taking req_lock here should not deadlock.

Wrap the trigger command with hci_req_sync_lock() and
hci_req_sync_unlock() so it is serialized against the cmd_sync work as
the contract requires.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: af395330abed ("Bluetooth: btintel: Add Intel devcoredump support")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig),
    clang 23. checkpatch.pl is clean. Not runtime-tested, and there is no
    reproducer. I do not have this hardware.

 drivers/bluetooth/btintel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index ca98bd106b86..c6cfbfcfed09 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1713,7 +1713,10 @@ static void btintel_coredump(struct hci_dev *hdev)
 {
 	struct sk_buff *skb;
 
+	hci_req_sync_lock(hdev);
 	skb = __hci_cmd_sync(hdev, 0xfc4e, 0, NULL, HCI_CMD_TIMEOUT);
+	hci_req_sync_unlock(hdev);
+
 	if (IS_ERR(skb)) {
 		bt_dev_err(hdev, "Coredump failed (%ld)", PTR_ERR(skb));
 		return;
-- 
2.25.1

