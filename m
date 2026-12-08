Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743022;
	b=4QwJwTQwuRxh2e1OZplT9h3829kTJHRdIkZ/eA/Ovkc+/59HVmKcJnhSUtl3KtJzCFos
	 gn0hzuHwv2es12r/bhE4V6e3UZ0Ey2IIMJDhufgWa6IFrAAmDIr2LSvYsK3/+wUEUaXEN
	 KcKtqvHy+sVyEMdBvklxVVNztOnWp8aes3IcvGz6/Y8DFYf91OWItNHSF3M5czyCUSLWH
	 8G4V4CZEPDgzkSTeU0aavVun7Uy9WvJDDl6/d8koUi8ZtdqwAOWOdqtm0FL6a2CcG6jJc
	 ZFHfpMpcr+cVvGRW57TjdqV3ytqdngm3iUrjCqbupISxEOJ22LJxYDcSnq0kT+0e3Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7ga2VVomiHqfrba5C5nE3U2Pjdeog3XqT3dCEg5xxRU=;
	b=3RxM/riSn1zISpuOopusPo6ZGG21jkaGV/qgVqe1MlsNKS0wNeQ+0Gn3x/L0nkEuU7Gg
	 4Dd9WErnprtJdT7Ns/pROBdnZxoHXnjiwyPWoM75GtdRpq9p9kFtHD1F2aPhSJc55euC3
	 LiVyfNE2DffsqdztkYrrrjQnAqe01WwMTYoZG3y67VyEtGzVAsQadXXKd/vFj42UbUVLM
	 EhgzxXbyyvf1maVC6xkxKm5+L3bqUUlDrFOKSsK1TSoIYAkJNIv9celDG8+moL9yHjNAe
	 4PF5CRBckXsv+JbW1FZ0RZ4uRjX4jvoecO3MImgwo62FFM4EMxzonCK4RLfcm2Hymqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAWjW3vN;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF3C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAWjW3vN
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so6040737c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743021; x=1797347821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ga2VVomiHqfrba5C5nE3U2Pjdeog3XqT3dCEg5xxRU=;
        b=wAWjW3vNIIPVCsDEPkv/aRw0J1OCl4XZ+tyD8yIwrp+WalhOdb2h3lqMsWz1bMWSaf
         B6Igsgf8z5EGJe4ql3IqRoqfdlcKXx3MVAHbrbKQ3miPLX5jcrYemY5JOJx2H+a9fNSA
         4PknSqv8xgp0EBEtx/FIqmMQrB33UnMUfBNBzmGgoHnjrnIz1oHSCVaTRJnUvhgGuWhF
         sL7x3GI25R8cEaRDMyoND4C2B5KRp15QkCDKdtI1KuTomEUURZtvDlhPQpdFkl+gZBM/
         bWhFWX4MjAohHOIR2SFt44g6RPlfkWajOcW7WIWV5uqLQeCHUD+NtJICKMmvRw8s5cg2
         +Fpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743021; x=1797347821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ga2VVomiHqfrba5C5nE3U2Pjdeog3XqT3dCEg5xxRU=;
        b=eO1CsdqPd7GONJgtpJiGLilxikVscI1qmvTXjbYtCYJwWj1POjMBaU2KZbepB43ffC
         L5a0VK5cWW0RU+IPOFn26ICk5TN31CQ3oOZ03WF9XKSGxd3GjEnvfOumc6kuUzWv7v+/
         JdHWeOkXkKDC+W2/Ys5yELvrpsnwMqJRLUaN6pPVopYg3NPbFSQ7xb4cj/Z1ARTEDbah
         mdGWwWUhYWqp1u9DM3PglBYCjA6/4zs2pUA+0u2F+Q+wP6DMJzdtb7Arah8VERT4ZMhX
         p+LM3fkn5M3edKdcDrSVf8LSU3ffwDMZn/nNcKU0bQWKQlmeQGvyw1toIvZFVYcpQ+sM
         mbHw==
X-Forwarded-Encrypted: i=1; AL+hErGRBo9qIqf0/cfkOHMKvifyyCDEvWIMqQU3qNkn0tpH7wCll9SQnhAJHOdhEoABuMwINaAFkRqvarXz1mM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AVOjLWkIE+N6SHQjlgz/DDPPXh84AXaTaODrmnhJs+G+eHNPZ
	bwNEGJFCE6ocI3tCM/uRKs8oTun2zTjTrjWhQz2nEUBjyw1Ur8cKoy0N
X-Gm-Gg: AZFdTZeA43eXkNerPJOSkafl/cwL3WXTLl1Yn5EmdkBZqXFXOiUERYmk0zDSmb4x7wD
	z5lPE8eoODSx392YYewtZFKbOTAu15uHBXXPm8Vw+3XNu9SmUl+ts9E+kYhzHmGHSR6AZio1j9Z
	Wg40UqXxkB7bJLmTp5UXByoUGXOv/xrKiDH29VAaeU3v25PZ79kH+C5a4UgEhXrvuEN03URbvdS
	CEjg//y39VxNII4qKrNlUKNAxOmmS0dozI+YyWM9Bgv6N3mBggzqnoqaHVxrwZLW7x8RDGByjEg
	LuYWnLt1VaHRM7ThumP/irPlcu3Bjc1X0fClhERHI5DyG/SWa5YSpvP9t/6PQTWhbmnSgGCrtbu
	zLlLfEUCocvZxsg0EcpXJfThcO+ni/lw1AWKU/VulGtUyjg70+AudfzoR4E9OZF5Fr3BVL4XTGn
	O4XO68bG5TNFLh8SbMxuWWRygachZt+TiwAi8dJJYCxu6MubqdlXLHRzQefKShNdh01pu3AXW2h
	TxGfxllCKXgF8PicVmUoq0ypNPX+alGWUaDWvrCx+YCsyfb55MSBGJnBKLQGpK9mDdPJk4GIa9d
	wOdwvaAQ5NWqwgVATqk0HlM7hT4ZvJ+SdTPvxtfQ+R9wfPBqlcW8Qas3AC264q0mOW7aeQ==
X-Received: by 2002:a05:701b:2604:b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1b5d70f166emr16332662c88.24.1796743020767;
        Tue, 08 Dec 2026 07:17:00 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm44935767c88.7.2026.12.08.07.16.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 07:17:00 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Johan Hedberg <johan.hedberg@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] Bluetooth: Fix BR/EDR link key PIN length handling
Date: Tue,  8 Dec 2026 23:16:04 +0800
Message-ID: <20261208151606.62341-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Legacy BR/EDR pairing (HCI_LK_COMBINATION) requires a 16-byte PIN to
qualify for BT_SECURITY_HIGH. Two bugs currently break link_key->pin_len
tracking.

First, commit c82b6357a546 ("Bluetooth: hci_event: Fix not using key
encryption size when its known") in v6.15 made hci_conn_key_enc_size()
return &key->pin_len, overwriting the stored PIN length with the link's
negotiated encryption key size and reading the PIN length back as a
cached key size.

Second, commit cb6f3f7ace0e ("Bluetooth: Fix setting
conn->pending_sec_level value from link key") in v3.19 left the pin_len
argument to hci_add_link_key() hardcoded to 0 in
hci_link_key_notify_evt(), losing the PIN length on new pairings and
zeroing it on HCI_LK_CHANGED_COMBINATION updates.

The series is bisectable. Patch 1 gives struct link_key a dedicated
enc_size field; applied alone, it fixes the BT_SECURITY_HIGH bypass and
false key-size downgrade checks while returning 16-byte PIN reconnects
to their behavior before the key-size aliasing change. Patch 2 restores
storing and preserving pin_len for legacy combination keys. On trees
carrying the key-size change above, apply patch 1 first so restored PIN
lengths are not treated as encryption key sizes.

Zhao Li (2):
  Bluetooth: Store link key encryption size separately
  Bluetooth: Fix PIN length stored for BR/EDR link keys

 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_conn.c         |  2 +-
 net/bluetooth/hci_core.c         | 11 ++++++++---
 net/bluetooth/hci_event.c        |  3 +--
 4 files changed, 11 insertions(+), 6 deletions(-)


base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
-- 
2.56.1

