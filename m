Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743035;
	b=sJlnf/0MejGpp3cPK10U4+DC1mpIdONzuVHImeT/AMYu+zbEDaKA9d/k7UHRJkTDNOBm
	 g/b4ATp8KL2PVnHL4FLzCg372rQx2rxZCspKDvf9Bx2iCpoRFUrIGNskiv0UPfsVBhrZe
	 RU14Bxd7HUirOdGCFZh1vy7wBTUl//AjcSiR//V8iJOJWCvw0rptU4wleU2Lg7P0a9G2O
	 XoKa++rPapkkc3GAhDke4UjzsYAc9scYXVYzPWZ0jTCt61fB7xPnFt3/o7NkF0WNeFPG1
	 0JDu0jSpP0yQTCdN+NTkcH/Y3mD+1mDw158ikMVm7hgp1vHeKEciFos1Ryf+zg42Fzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BgjPyxGypgJUsTsmUuOyVLGKygMSRsokEm7CZ+iZGJo=;
	b=3OtyCnucc4javive6DG/VyeomkQbamJ0Oz/N8+y44Tfra9HiC+BAVBeFJbemE6eTskXu
	 ZFS6bzRJRxRGGsb03wGQAgy9/6+VqJGRpdZ4jdBMBOXejq5d0VIlRWeqCHIDraXNABDtF
	 JaHPzPgfLWGQmSKh8UTXNXw/1GhknD06QU/Ias0ZKrqN1wPSQof9GdJRnnnphTK+dfCJ7
	 +6+rw4uJRa0AxtFqwo2h64DakZqP4quaws60dG/JQ0v6b4MSWLrnT/OajHILNV0M4BbFb
	 kaUnoybYBeRKt0OpGxazd3ioL3nEshbYHswK0MY/OB1jXJOacSuSK+H9UQrsWx6lyVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEp+ypCV;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFDB606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFDB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEp+ypCV
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so2044448c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743034; x=1797347834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgjPyxGypgJUsTsmUuOyVLGKygMSRsokEm7CZ+iZGJo=;
        b=ZEp+ypCVVYjToU+aIlhG2XQWHZ3YQxpOyCuWRaRLnsCrfGrrYiEj4lxPIKWa6kBWjj
         DdYF5K2Z1EFt/GHT07X2d9VOGAlpSr+v7uZE0b0twZy5Ryts2lPPS1v71SyhpGEAd5fS
         U9mSiFHlAE9YEuTj+/527b9EDmOXAVDx59LLfT4fLSLLrfZ2TUQq6o/xvvFW+VqTBWof
         ebisDIKMpnJGpQuUKJdrGpQ+vj9pd2EZrI/xSQJS6Ra+x/Z/FsP79xzc2/D58NjoTREe
         Fhn/HZOYnzibanQlwJ2rakeokbR8O/o/EneME5q/nRLBSDBEnbRewtxMYe9He/Sb3UvN
         w8lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743034; x=1797347834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BgjPyxGypgJUsTsmUuOyVLGKygMSRsokEm7CZ+iZGJo=;
        b=hcnOWgswThAd6W/hb8gYExI/1brGF+TVAV5DZdIXg/ZG/lDbiAuk7a3yheZitDy6qT
         jh36k0rZXZNYE1A2hb1iYqwC0xNIVS6qz8GL+e06Ag/7Ydohbys+MwUXYYBUz7mJuRcD
         qM9IyQmxkpqcnL54Q939E8Hg0kPedtI6o018XidYpea6fcShJqEWyitj3DzX+8jwVTzo
         VTtK4tlD16SEcHeIsa5i3QiYeIy+D8waWUZx5TJogavxhMdil8SxfEbLHZaKiqgoXHX1
         sTCggUG8M2Osf+9jSVaRukRUU07V4xLwhju+OJs1Jx2yHgaqRqQmaZth9PvNlZ8k1lne
         nVSg==
X-Forwarded-Encrypted: i=1; AL+hErEFDYcUukvdkXi/5ij7xUfZl0zHZk/oBum1gLfSe5hMbnoTPrsZtPAFX2ovsZtaSjYHsh79LAAbdYTBdgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p3mwtJjYRqAFzTR8DwxfUMOGk1lwXasc4gai7qSxTpu96ggMK
	PVkFNZgDh6ZsEwWVD6q5+Y84uWvp32hJaXOGg93veZuCjGhzdYcDDmyU
X-Gm-Gg: AZFdTZdMx0vcLfu7bZ1V+gt53WZsbWHPpRxeUVAOJrnXVdcM+RU2weUu95oCUzMqPO+
	TlREkQqrT72+GI7knNoDpUpRC1K4/d+75ltUEhnYIMX9eXss7doWS6Nj1s/nBS3vmLxfVPaSUKM
	5qsDUprwBcmsJN91yt6dtibvteq0YT5rzBBLbEZQ76dtTALPdVEiL+hJ+j4HzEwvQ4iIa0y5sMj
	1Ix5fxmHsSnsmyZQexThQUHREcIo0zeUPRp/9D784mbpAs7B0Azq+D0QtP1HV/F8coiCCdh82es
	hsuKCDiLZvwfoO8P8WGykNXqSgGvu6peW11DHEDpX2sjHZWcvcjcZCQa0dTsT9lTjYF08CO0OKj
	IDWnM+xUpfzSIxamQlHUxPMynVIGizDhgGyhFkE5XYKkS/RqStaGlLusy7L59aqWYlAjw7hVOps
	jz78vlJd1NvQpnz+fK3soTmLIY2EnxCUJq2yUkX+cR7txdqB6D+vMqoUwuxItiGed7540PTIy/r
	M4I5m1PAtNkHA3dwyShFUJIRIluXfBheG2h2OFLNr431V41ZCVtJF1tVb0Vl0+AyIWcNSpXBOKz
	pbIxN8UsyAE2yULT7v3oUS+e+1pHTXj8OFxKBC8/lJIqW8LsGHOx+DZI1WxJS1xNhQ3J/KmzP2A
	ZUlU3IE4uS8c84g==
X-Received: by 2002:a05:7022:282:10b0:1b3:aceb:b8dd with SMTP id a92af1059eb24-1b5d711d182mr13953164c88.38.1796743032221;
        Tue, 08 Dec 2026 07:17:12 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm44935767c88.7.2026.12.08.07.17.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 07:17:11 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Johan Hedberg <johan.hedberg@gmail.com>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] Bluetooth: Fix PIN length stored for BR/EDR link keys
Date: Tue,  8 Dec 2026 23:16:06 +0800
Message-ID: <20261208151606.62341-3-enderaoelyther@gmail.com>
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

Since commit cb6f3f7ace0e ("Bluetooth: Fix setting
conn->pending_sec_level value from link key"), hci_link_key_notify_evt()
passes conn->pin_length to conn_set_key() but leaves the pin_len
argument to hci_add_link_key() hardcoded to 0.

hci_link_key_request_evt() requires key->pin_len == 16 before using an
HCI_LK_COMBINATION key for BT_SECURITY_HIGH, so a legacy pairing with a
16-byte PIN cannot satisfy BT_SECURITY_HIGH on later connections
without re-pairing. MGMT_EV_NEW_LINK_KEY reports a PIN length of 0 to
userspace. On HCI_LK_CHANGED_COMBINATION, __hci_add_link_key() also
overwrites the existing key's pin_len with 0, and
hci_link_key_notify_evt() passes that 0 to conn_set_key(), dropping the
16-byte PIN status on the active connection.

On trees with commit c82b6357a546 ("Bluetooth: hci_event: Fix not using
key encryption size when its known"), hci_conn_key_enc_size() must stop
using key->pin_len before nonzero PIN lengths are restored.

Pass conn->pin_length to hci_add_link_key(). In __hci_add_link_key(),
preserve the existing key->pin_len across HCI_LK_CHANGED_COMBINATION,
matching how key->type is preserved, and clear key->pin_len whenever
the resulting key type is not HCI_LK_COMBINATION so SSP keys never
record a stale PIN length from an earlier attempt on the same
connection.

Fixes: cb6f3f7ace0e ("Bluetooth: Fix setting conn->pending_sec_level value from link key")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
---
Tested in QEMU with hci_vhci and an emulated BR/EDR controller.
Older stable trees without commit c82b6357a546 ("Bluetooth: hci_event:
Fix not using key encryption size when its known") need only this patch.

AI assistance was used.

 net/bluetooth/hci_core.c  | 10 +++++++---
 net/bluetooth/hci_event.c |  3 +--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index c827e52ef807..7ecab3ef813d 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1372,12 +1372,16 @@ struct link_key *__hci_add_link_key(struct hci_dev *hdev, struct hci_conn *conn,
 
 	bacpy(&key->bdaddr, bdaddr);
 	memcpy(key->val, val, HCI_LINK_KEY_SIZE);
-	key->pin_len = pin_len;
 
-	if (type == HCI_LK_CHANGED_COMBINATION)
+	if (type == HCI_LK_CHANGED_COMBINATION) {
 		key->type = old_key_type;
-	else
+	} else {
 		key->type = type;
+		key->pin_len = pin_len;
+	}
+
+	if (key->type != HCI_LK_COMBINATION)
+		key->pin_len = 0;
 
 	if (!old_key)
 		list_add_rcu(&key->list, &hdev->link_keys);
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5e8285..8e1eb2321bfa 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -5325,7 +5325,6 @@ static void hci_link_key_notify_evt(struct hci_dev *hdev, void *data,
 	struct hci_conn *conn;
 	struct link_key *key;
 	bool persistent;
-	u8 pin_len = 0;
 
 	bt_dev_dbg(hdev, "");
 
@@ -5355,7 +5354,7 @@ static void hci_link_key_notify_evt(struct hci_dev *hdev, void *data,
 		goto unlock;
 
 	key = hci_add_link_key(hdev, conn, &ev->bdaddr, ev->link_key,
-			        ev->key_type, pin_len, &persistent);
+			       ev->key_type, conn->pin_length, &persistent);
 	if (!key)
 		goto unlock;
 
-- 
2.56.1

