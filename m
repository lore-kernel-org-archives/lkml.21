Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272974;
	b=y+X4MxMEiDilvfHWBJ+RLPmw6XuqCqZ0T2UgIMb+IxNtHczjY7qXDQrpigmzbqpNQHo+
	 qLElDr6n1onSeaNLnlrEjYtkaHhe/vl4Hqqw8j19H6iLrohsMjg9svhOTmTIIGr5wdopH
	 lR1gXx1x1R6zVoqRgJXV4u6TWFw4iq90xHed2K9x9pFwHNbQIATkLgjl90ZZV35Nf+2ei
	 G9xkPR5WieP8fQzuwWpbBKCZZ4MV4PZsvAHt2iStHW/qrf2+U51c+nrxQ3vv1s1EpROb7
	 X/oCxy9yisygnADNnCkykB+5wt5O/zdvcKTNfEccg8N5zS+WVosy3AZcso7ScfpspYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=bHaVDRc7fReZOFLdF9lRsSzs6lYxHx2Gicu2yzt0HOM=;
	b=2upJpLLfoWaowUa6JXaq/gI5912B67e+iy9y2JXOPT9XIbFRkloeqE4DJqrdiP1Wds6d
	 cEBMpvkpNlJcGQIl476TnfvSsHsLRFN6bJf8d9gPUnZBkyc29EOisC5PmiZWZX1TJuc2E
	 WX4ubremLelfUyoGyQJen4Col8abekPIoB2ccx/4/ImQ1AHvqZWvVsw8albbemiVVAPRI
	 O/r8A3ceiSX0+2srnpgSY/CZVLHDX8nqLZeqBPHEZxVQw+8wRx/WxmeiLV5cTtLsXr3MY
	 GnCUXxuX55HO0Qb7Yu2NsEx1xALrM5f+puOfmjKrx3mBTR864TGNFiHbQgslqsPE1KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DazboR6E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721F0606A69F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721F0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DazboR6E
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9a13fe9a76bso578782241.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272973; cv=none;
        d=google.com; s=arc-20260327;
        b=Z4mUtswnT4EBSIc14NQ6TLSAenJci7XBgM6GLpY4XXxsSZY+yjc4N+YpCiqgDto+3f
         7MFz3ERjVe6rnGfusv4t6fd8yWLj2v5gzJNlj8bGxIJEEM/6ORKlouh/54nGZlLJ/n05
         L2KNQfOD1yKT7iu2vdrcYA2R7SjlBrFtl3cA/C57Qz7dmSYjvktvByXOKAuLxhyaVtOT
         3y9n41COS+2DKdQpghKZSkC38TUkwDv+nc/nk5sMNA8WDnGxT7fvEqGj86y4bZYbPCfE
         2fxFO7M0QumRpU1o6iCJXXgFj3F2P2g3lESjRPusMDbrO7FkyxAqD7cyI2/If6tiE+qq
         fISg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bHaVDRc7fReZOFLdF9lRsSzs6lYxHx2Gicu2yzt0HOM=;
        fh=iEpP55YaCqCxAAVw0OKQFSBQ1j4pRaqNXvzq7+kjzBA=;
        b=EEpMOfb8we5/7VbK2gPBEKpObrwK7PwO9hAuQGDsFWLsMANBnqcoCbJ51vr+HoHAAy
         WDa5p0oVv0r38kuNDJiGa5G7TllPemDHvR6uNyXtb/lvgollN+uP1MAkeOApYtvmmuZn
         3GptbtDBZjT9SqKh2fN0eQDFjyIcehr/gJhc/askiY+3IJbz6+8vcJu3SxwfAvm72zz/
         0aTXAOQGQGZ3sIs6iXwThOkpnkpeAZaJC7S2K+58OPbbgHe6WC2QnQGhF3W/CuvKywLU
         jyECNmCKwUBfF/sDw9Ba/CfvfANl+khZVDHm+upCDmRNOrbI3TNp95nyHbYsbdtKh848
         xyYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272973; x=1797877773; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bHaVDRc7fReZOFLdF9lRsSzs6lYxHx2Gicu2yzt0HOM=;
        b=DazboR6ER/H/Ep7mheEqwUvFdNtvo6xe/IIN/klmtVoLXylTeGnKc5AUT0mCbg0rlG
         1zy8gT2fTEDiEwiKBXOKue+nER0Go5F+fFdn41ak17JxxC1ExHihZv9AZdqCF0vEMs0A
         79w1x7UwBS/wIMMqV9+2MlTTFa9wkKPYwYOO/K/A1amgHICPV08t085BY39opHQgwNX4
         PJ7T/sfhnQwGXf2+KcEg1MlOksD+PCO0ZrQBuHzQie9TZHXD+6SSftn16tYROuKpBLdF
         wt8wfFgEuCAsayNQInRYrkwe/e3ZSChWxqL4FYAer3eKKBFkkswcwJAiaKpAvAcVVOqU
         EiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272973; x=1797877773;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bHaVDRc7fReZOFLdF9lRsSzs6lYxHx2Gicu2yzt0HOM=;
        b=AQ0CRJe88fLrNOaolfNOIeOz4Wa8ECOWnLeokYTq58mbvDEpRUXYsCfSrmAKzUaHS7
         H2XgcbEE9MVXt/GbGC/Dw58b89wlOozKSBoFLeqcOB7IrhAyRW7Wnj3ywu1AIYLS/620
         IWogpkbd6f+1LZML2Ce2OfFhrfoTUZC/nqHT+XObYGA4qKNrF/uRB+WJ8ztIGZ+jCsnK
         6arUB+NjqE+WZ4C77jCxnLwiJx2Y90UicjVlDvzoAg6M8WLRZC0zAvsvhFncoHWoIu8x
         zS7tjDIR31oy/s1U7W9uHrquLcmuOHLnpKILi8IRvs9t8D0F7vXORDbQSdVtyxDRdUH4
         31Zg==
X-Forwarded-Encrypted: i=1; AL+hErFzltpLVlBemN6FaKCsC9Z8sX1fRKFX0t/xDmmoXcksiNjoXwQ/HO+kK+Pc/NqsRTWUVqYPw1Dn3N4u4sw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7QF28xxLNIiJg+PEqE33kx6S1gIUYinUd+pp4Qk7oYZ1DYHfZ
	th+boZSccyXtVpZBt1AzW6bF4VtMEdI6vJ6XcuHatPe6wQDWPQ2zQS/KNHA846aj2e0bVA/5QYu
	MB0G97iSR8BMEZNPI91PfWp8osEqsccU=
X-Gm-Gg: AZFdTZegQ7eTu3hu4Y6RH3fqEv+4adAgdgXsunoW6YpNwEaurvVBT/HWvaGorpU1JOS
	o60EfrtqPMzg7sMS7pOTbmN1UXOdOs2HIDeIloNwvhPNkKlaEwuHVtyhmw8t4lzkjXDPTET5YFD
	jZGzqC8FvMgdlfjBWq3Ty3YBVOAMujnKfPI1vc+XcjFtU2qKIS+thMdE6cphZ8fSW8HsMWD0Bwq
	tkusrAOVJ7367gV1IgKbK8toBQDjYYbOI4citGqS+IG3p42Rf38OiVmm7tdpwbvFv/obWVM+DLD
	OTVY5jNman8+bmhLnYcYvcrQhWoaSw1mCrMdjsSfpQg4k3XL4qbvG1mGB+YP4HYeSeGYBG+RA9J
	CtwRD+JO49QbPUtGaQK9UwZOOXjPrrdC6fBSEi2G83vS4b1O0c5dEcBuw6YKQzAE60CO8mymrdf
	z920a15nNXDZ+Wesadgk/NpCuh+7trjW6540+4JfbXaRkLG1s3VkeQ/aQuX+uE5+Bm01i/ymu7b
	/aSuRN8mgkOD9mX+DfKpmQ=
X-Received: by 2002:a05:6102:e0e:b0:7d2:cc5a:f0bd with SMTP id
 ada2fe7eead31-7db88cf569dmr3850122137.19.1797272973395; Mon, 14 Dec 2026
 10:29:33 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:29:31 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 13:28:44 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: David <volcmen@gmail.com>
Date: Mon, 14 Dec 2026 10:29:31 -0800
X-Gm-Features: Aa3M54qUUTY_zD8vc2zfkRCUFXrp0X_kvkQHzE26Jy9zc97KC11E7CNqKVIZYVQ
Message-ID: <CAP_gZfJK_LxZ3me4PvsBUgZwXsr8jpCL+-sqV9dTogDj8u9ykA@mail.gmail.com>
Subject: [PATCH v2] Bluetooth: btintel: Avoid completing an exception dump
 without payload
To: linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: volcmen <volcmen@gmail.com>

btintel_diagnostics() starts a devcoredump before cloning the exception
event. If skb_clone() fails, hci_devcd_append() returns -ENOMEM. The
driver ignores that error and still calls hci_devcd_complete(). If the
completion allocation succeeds, the dump worker can mark a header-only
dump as complete.

Clone the event before starting a dump. Free the clone if initialization
fails. Once passed to hci_devcd_append(), the clone belongs to the dump
API even on failure. Request an abort if append or completion fails.
The abort is best effort since it can also fail under memory pressure.
Keep forwarding the original event to the Bluetooth stack.

Tested the driver functions in a guest with a synthetic Intel exception
event and the HCI queue workers paused. With clone failure injected,
the original driver queued INIT and COMPLETE without a payload. The
patched driver queued neither. Both forwarded the original event.
The success case queued INIT, payload and COMPLETE in both versions.

OpenAI Codex assisted with the analysis, implementation, guest test
and commit message.

Fixes: d5359a7f583a ("Bluetooth: btintel: Direct exception event to
bluetooth stack")
Signed-off-by: volcmen <volcmen@gmail.com>
---
v2: Resend with intact tabs and line breaks after the mail client
wrapped the v1 diff. No change to the intended code.

Based on bluetooth.git b8897792d795. Built the original and modified
btintel modules against Arch Linux 7.3.7-zen1-1-zen headers. The guest
ran the same Zen kernel with its packaged Bluetooth core. A test module
compiled the relevant functions from both revisions, injected failures
at call sites and checked the real dump and receive queues. Initialization,
append and completion failure cases were also checked. The test stops
before dump processing. No physical controller fault was induced.

This came out of a separate investigation of AX210 disconnects.
There is no evidence that this error caused the disconnects.

 drivers/bluetooth/btintel.c | 39 +++++++++++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 4cc5273..e43ce57 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4162,9 +4162,36 @@ int btintel_configure_setup(struct hci_dev
*hdev, const char *driver_name)
 }
 EXPORT_SYMBOL_GPL(btintel_configure_setup);

+static int btintel_dump_exception(struct hci_dev *hdev, struct sk_buff *skb)
+{
+	struct sk_buff *clone;
+	int err;
+
+	/* Do not start a dump unless the exception payload is available. */
+	clone = skb_clone(skb, GFP_ATOMIC);
+	if (!clone)
+		return -ENOMEM;
+
+	err = hci_devcd_init(hdev, skb->len);
+	if (err) {
+		kfree_skb(clone);
+		return err;
+	}
+
+	/* hci_devcd_append() consumes the clone even on failure. */
+	err = hci_devcd_append(hdev, clone);
+	if (!err)
+		err = hci_devcd_complete(hdev);
+	if (err)
+		hci_devcd_abort(hdev);
+
+	return err;
+}
+
 static int btintel_diagnostics(struct hci_dev *hdev, struct sk_buff *skb)
 {
 	struct intel_tlv *tlv = (void *)&skb->data[5];
+	int err;

 	if (skb->len < 5 + sizeof(*tlv) + sizeof(tlv->val[0]))
 		goto recv_frame;
@@ -4178,14 +4205,10 @@ static int btintel_diagnostics(struct hci_dev
*hdev, struct sk_buff *skb)
 	case INTEL_TLV_FATAL_EXCEPTION:
 	case INTEL_TLV_DEBUG_EXCEPTION:
 	case INTEL_TLV_TEST_EXCEPTION:
-		/* Generate devcoredump from exception */
-		if (!hci_devcd_init(hdev, skb->len)) {
-			hci_devcd_append(hdev, skb_clone(skb, GFP_ATOMIC));
-			hci_devcd_complete(hdev);
-		} else {
-			bt_dev_err(hdev, "Failed to generate devcoredump");
-		}
-	break;
+		err = btintel_dump_exception(hdev, skb);
+		if (err)
+			bt_dev_err_ratelimited(hdev, "Intel exception dump failed (%d)", err);
+		break;
 	default:
 		bt_dev_err(hdev, "Invalid exception type %02X", tlv->val[0]);
 	}
