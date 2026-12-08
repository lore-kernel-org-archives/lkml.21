Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743028;
	b=VMHLQIpCb7IoPjb1nTP/SfXRLbrP1Qye46mtWgeeD5qX8T6zdKbdrU0n97iD8R1lp7x9
	 3CNYjsw7MChDrqhiuf0k9faR7eVXJiFm0FSAgXDomgDu/BTRrr/Zx6pQUpcsTWz8aawi7
	 qHd67WaSoKOKsUuWbwc8UBq7wkyi5qt4cI1b1kEf/+o0lJ1Zn9YBSUAcnHQAipzbQ5pAY
	 yglVFNGhRCS5RNL0uiUga63sBmvKNgZt56WseiOr2dabcVPxr+pmXlQ/Ftu8rVuwLBdcU
	 jcu0Lj8bU4ahHMdh41o+DFrE4HXuw0o3Hr2sVREru/Ew2161fYJA3pjldUF3WFBFTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ruu8gd9UofKhALH+hDuWvuD8IRbY2F/+6Dc7s/K6rQ=;
	b=O/9ohxuZqQFF6gjYMtzDoTayQ1XC1yzDSQQ1DGiSvS9FZFEXb4G6j+VfAJ887k0NSaUq
	 M27GS4BFS19Nnr6R8MRC63ubJcX9HjEXZUxreTigO9ymek4OSxAXd98LDdQ6vk4n+PXJW
	 mzZkqHiB0Dmm9PCgkBthqztMkBrzwoOS6wXd71kkogrO3MBytBQR7kAgAfwcMsxnGQ+Jw
	 K3zvbKoeB+PFxjzZcZGDKFGyjrVFAp0LkKt7LqqKXhbS3EN9gGCv028uV7i8kJ1XqV2ow
	 gYJ6jUpfFyMnmJNyhPIUHtMT71cTWX5p3qIOK0FIR5YyMdpEVb51iJL9X+ZVthIt6qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbUmKrdq;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD3B606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD3B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CbUmKrdq
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so6692753c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743027; x=1797347827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ruu8gd9UofKhALH+hDuWvuD8IRbY2F/+6Dc7s/K6rQ=;
        b=CbUmKrdqUolFgE5+ZXH1MKIukvKR7v5LagXEnPk+rFr9nE8OZsRweRsq0g982G4ZaT
         RI3lKO9OAftomvhWz5OrHMAGxFYX6qmzVdXwKWyNzUTSExirteBAvGnrfPsZeHBw0MM2
         Vq4ZFQreG1H0mGEPR3PcZsA3DmhKo9YGfUG+7xfCIFzrswGWfcYqmfBtsFSe14LMxRWK
         wiuOyAxZMKi9VGIPs7fhPzUIi2jfVeZlgOMnY5SfnzdVHEhEGyiRmvmETRebbq8tQDKm
         QfsNKzPUmnoSoprMkvXR5CZPmgxjZ42aq4jAMa6fISXT1culRKcsim0kCY6tjjk225aM
         uQxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743027; x=1797347827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ruu8gd9UofKhALH+hDuWvuD8IRbY2F/+6Dc7s/K6rQ=;
        b=Wnn9Vlwu+w4G80w0QD3aP8BNfAZk+o5lLGdZiqhWAkxv/G9ausavwo2rwOJU1dQnip
         CuReOhV6ExdPM1JzPyHwTssZLQ9SObGMj++ghvCcEn/H7YVpG3LEVicxm72Iv9vgmFuf
         0rjCMo83WHVgwLTMlQ424Ma/bx9M4N79+vbRLxPxvqBzwtFWUQ8+9l2MsI5ClWUtXzZM
         XllHEgiBC1c9Mh9Nzf+CJ6YJO4TdVKogVwPMMHHG/sNrFDad+XM+bHiCmlOpgpzKozNX
         MWwwFpEt/oe3YUUYnyBOS4PdBpBeENk92bHVJSUvdBHm20E//s1qwV8m80wcHaEVULVV
         dPtg==
X-Forwarded-Encrypted: i=1; AL+hErFPnhySykUkPwDzSfbSjVtybEE/d2J4EJvTPM4Agk+K3/c01EADulLgtfCKJtn5+4ex+yRPhs3LVpf0sBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7i+A7iZQJaVQ1Rzl1D+P9y8LsIGUxyoyTe0S1/RvMfJjToZ1I
	5zFHWDear9rin2YN/7xUoBtoExF5Pr6sd5+dO2hNe2vCkZRYmOL/Uc3o9EaLQOn2
X-Gm-Gg: AZFdTZe0gGGLK4bvcTXO3QQ5FoA+bd5303qkWJExv1lrgwMEUhBzt4V5ung4002cd+u
	poT6rMzyonuUmPH5UYhcNeqajHt2/3ccT9tDSOSbdweIEqyikw2T85PtdWz5K788C61y1pohady
	1cmyFl/30bK+03MgoP+FaAkEb0WuUe6WtPKK6ZWVgzTIKFVjeOsxBO5QG5uqP2LchckZYfO+w6R
	SYhGs67KQbb0FqyZ1VLnH+jmr0H5OvR2RAUShxVD6ZjQGsTxELIiGlUt/pnVPqADcklbc3aRpPW
	gvhT9mO9wBvkZZtd3eeqM/Pltf7RxVAhjqRRI62pyRZY4/KVuivuxHSjWFKPA+albtQ+A6fdpme
	KwNb6RrNWjc2YetKZgXa5WmFdRbiwkQEs2XZ13JLg3sr/OyoedikXVEDZmgwnuvuIohNUeBnz30
	Qp3db9qYylc5c3l+jSuwRbBlNN9SRtXI0QJS/NKDHzAmpFxi5QCjF5tUWFoyVabc6jNToy4WGSg
	osBYBVKTM1PzRkF9UTYutXvIFjy80fBcfpqK/LAQv5x9cg42Y6mC3iWE9uVF9V/KFMY/yXy8vlc
	kbGnT05XyGPnVbhajIMzM3YRXc98AVZ3aBwDSM1k1LiGSoOShl0g+/dMHm1OCIKk2dmSxV/J+iD
	BqDm2Feh+d6wVog==
X-Received: by 2002:a05:7022:286:10b0:1b5:f642:c999 with SMTP id a92af1059eb24-1b5f642cb08mr2123363c88.26.1796743026787;
        Tue, 08 Dec 2026 07:17:06 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm44935767c88.7.2026.12.08.07.17.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 07:17:06 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Johan Hedberg <johan.hedberg@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: Store link key encryption size separately
Date: Tue,  8 Dec 2026 23:16:05 +0800
Message-ID: <20261208151606.62341-2-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208151606.62341-1-enderaoelyther@gmail.com>
References: <20261208151606.62341-1-enderaoelyther@gmail.com>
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

For ACL links, hci_conn_key_enc_size() returns &key->pin_len to cache
the link's negotiated encryption key size. Once the controller reports
the key size, hci_conn_enc_key_size_set() overwrites key->pin_len with
it (normally 16).

Because hci_link_key_request_evt() and conn_set_key() allow an
HCI_LK_COMBINATION key with pin_len == 16 to satisfy BT_SECURITY_HIGH,
reading a 16-byte encryption key size on a BT_SECURITY_MEDIUM link
promotes a short-PIN legacy key to satisfy subsequent BT_SECURITY_HIGH
requests without re-pairing.

Reading key->pin_len back as a cached encryption key size also breaks
connections using a loaded key with a nonzero pin_len.
hci_conn_enc_key_size_set() rejects any reported key size below pin_len
as a downgrade even when it meets hdev->min_enc_key_size. In addition,
before commit 5d005ded2cb1 ("Bluetooth: L2CAP: Hold incoming data until
encryption key size is known"), pre-populating conn->enc_key_size from
a nonzero pin_len below hdev->min_enc_key_size caused incoming L2CAP
connection requests arriving during the key size read to be rejected.

Overwriting pin_len with 16 has also masked commit cb6f3f7ace0e
("Bluetooth: Fix setting conn->pending_sec_level value from link key"),
which stores newly paired link keys with pin_len set to 0.

Add a dedicated enc_size field to struct link_key, matching struct
smp_ltk, return it from hci_conn_key_enc_size(), and reset it to 0 in
__hci_add_link_key() when updating an existing key.

Fixes: c82b6357a546 ("Bluetooth: hci_event: Fix not using key encryption size when its known")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU with hci_vhci and an emulated BR/EDR controller.

AI assistance was used.

 include/net/bluetooth/hci_core.h | 1 +
 net/bluetooth/hci_conn.c         | 2 +-
 net/bluetooth/hci_core.c         | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index a5a759e8f257..d7ca4793b7fc 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -225,6 +225,7 @@ struct link_key {
 	u8 type;
 	u8 val[HCI_LINK_KEY_SIZE];
 	u8 pin_len;
+	u8 enc_size;
 };
 
 struct oob_data {
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index efeeb78585c4..e98ea72a150d 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -3529,7 +3529,7 @@ u8 *hci_conn_key_enc_size(struct hci_conn *conn)
 		if (!key)
 			return NULL;
 
-		return &key->pin_len;
+		return &key->enc_size;
 	} else if (conn->type == LE_LINK) {
 		struct smp_ltk *ltk;
 
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..c827e52ef807 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1350,6 +1350,7 @@ struct link_key *__hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 	if (old_key) {
 		old_key_type = old_key->type;
 		key = old_key;
+		key->enc_size = 0;
 	} else {
 		old_key_type = conn ? conn->key_type : 0xff;
 		key = kzalloc_obj(*key);
-- 
2.56.1

