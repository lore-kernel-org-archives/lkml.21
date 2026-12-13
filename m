Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193770;
	b=xOWIDCx8WYwdWAg4O1GUOK3vzJ4E6TUQ6NqCSeYMmm78sQyArQA+IrBCcqsw41rRnqCY
	 J8edHA2q14TNAsb+0BHkKhY8npjXNMc0is7YQ7dRsYpY5RP3NJXjuYZWpvo3cSO9w/O7Q
	 wlHkdzVzDoaM+ZngY6F/1oov22l7jLEvXUo499tJkueZxMOs7tT2xXKF4jt75DXrRkai4
	 wDOp+GbJUbz+wbqlkdfHEtfowmStiTLfOOGKG1raXkp0iyYduGYemNjielNAjnjP88nvN
	 YIkkJPrJ7cULfmA3fe2nxLIdJxdeFjSZiWZUgQeeV5PC3EYcdekptjgtPb/aqud5dHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iNmhUgQVQJJTtygyxge6judxFbxNm/FRJHBCzOxDAqk=;
	b=Dr51CcvcHVp92KoI8o3gjL841gUjobpQDVV+7KU1Nrrs9tG113JC+x/KzBiPowE2HbVm
	 E3bbqS7yvXoqQnSC8mo57htTvfsegSqNB+fEczaph1r+Cpm/penM+fldocPBB1FZAaAA7
	 vlLkfJ/owMk8Iwi6R+jpUt62MTH0Aax8ddwWQmvUJweQ34bYRfhHcouep9qdqyKQXaHay
	 rf9SsioGHx6L03bVeqNTzez6JPfHBrZZyy5XfSbKJ4At/mAjRGvtGv6twBMy8qUiJYvAj
	 mAOwI9/4hk1H9cdxmecZzaFDD/x7Kuz+F+erjA5Y9mVn69RI10ExPjXdRZXC7pTFTUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfRVuw7B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81F5606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfRVuw7B
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so1287661241.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:29:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797193769; cv=none;
        d=google.com; s=arc-20260327;
        b=IPzLgOmzkKAYQtGWd8P+BCztx3Gl0N+020z/wcSE0gPsCLI2tmgh/ge/I19Md1tWbO
         esNteO2rgk5XamtgOYrEEk6TqmH1BxsdmZTIqYKSjSgRohHGrCe/two5CZx99AaxMzI7
         M5yEcUrsbs7umMIpaXRSAdCE6mYTngwzob8RtifjIcGjPuC7hgNfoFEmy+SuROmPyS0C
         xbunOK923/TK0q9kVjGzcOD5jDKDXgUbKtDid7MTQ4nzBJEQ68iY7TFnPO7+aaANN97e
         QbFvp2yThXCAJbukHHsCEVmTV4O0WVvcYI7yvu5vByHmVVmg4oFIEC5IqJGCQe7GLz0N
         w4Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=iNmhUgQVQJJTtygyxge6judxFbxNm/FRJHBCzOxDAqk=;
        fh=490yKNHcRH1z/m26Wfd3qCruDcOgtcdLySW4gZtQvzA=;
        b=NquIrvSKgyj70tzIY1LwN6e72mdygu0xqtdmG274Q1vrF+HLpEDSW9o8X+RjHVkgPz
         9ufxQyiFxwkWtcNkMHXsau6y66BsGxQZaM+6gW+bmMYlG1PFcArrsnAWnb9pn1uequNX
         uqEuRtHIeTozNaJWKQisMahe3He3a7aqEInDbdkYRt8Yh67SlXOaFHUFxhYSV2MyLOQc
         tgIJ+J5KAKujfY5zngP4mc6y0hvoyR4BWZZFc9gS4zk6DD/jqweIJ/NFUquYb6CtaaLi
         X3g0+tQKMsMhFJuhbQrZHt9WcwBYghdtkKXWLCd4JqIBuNHdajQIfMUn7OttB0SXtKqJ
         /8bQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797193769; x=1797798569; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iNmhUgQVQJJTtygyxge6judxFbxNm/FRJHBCzOxDAqk=;
        b=MfRVuw7BXv3CKs7mOB0K2AbXIB23BFPX6zO3I4rrZDqfIoTCl8bTEHWf01QXDd8TM0
         AfbUVnYh8ydZO4oUPMCF0UHBEGRPL5O4JA/w4eifnqnL3kqfTLAe3X1NvSTr6pmnyxqe
         QwhC71X7vCvUddqmbz5I67kO9wZO5Vk6KGLh3ngVgc/Ug0m8hbL1fdOKCw90HTkubdbo
         fLMU0WMZI+gxhHDcer2I64NuLOMC/gpvipygxfHe0QElI7ELIcCYDMfa6v8WazPbn9NN
         OqZ/bwdS7V5D8frsSnav2bMX5/X8Ver+SBFjiLhiaKguxqw0TKHQAhZB50/RKhgPxlba
         gjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797193769; x=1797798569;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iNmhUgQVQJJTtygyxge6judxFbxNm/FRJHBCzOxDAqk=;
        b=V7QfDWlAeaE7cxIjCLUDJu+flkoFZKeERredRmbWRM2GV4atamloky0E3hNgtijmmI
         FfRwqdDHUmwOiZ6oSoe6nW5XBtgDZiC4ChkAIaZzUL96a2nMyt3xdCcjirRZlPsM+MPU
         dWPQ+7weapIDJzFfosqy7MHqrzu3fxayWlK6CRoOxb6uZRpAnS2no/RQ1QWcJiR+nAJQ
         y/Np9viWH10ixzP4SN2j9LlA+ZnaL8AyNkQj6H1IfpiF2Ju7LKURu3tg7d1WyQki1TES
         yYNss+cNm6qLSS++s5IXYtLQsvLpOazJAnxKA/2eMLWKB9u5dUzdx+kGP0Cg2VWch1hW
         qKnA==
X-Forwarded-Encrypted: i=1; AL+hErFIqZw6kyd9uwClDnUPCYnMjAMK7ft0j2ne2WkqTEQie3zYFf+Nz+7JxCl1qlhowZdIxwXiAYZM/wNsbtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEboOL79qcC8q7iqvhie4/G5GQH0h3wwgVBn3wlPm6i5w7kviOr
	k1HFteKMIF/5ZqeXcA925KdWiwGDGvRcdp9dFt4DfgmjAgC9hHJuSiry8AeAw6M8aC4a3nXDs26
	Teop9NT5LfT4qtK3er7lASguDcXxGzjY=
X-Gm-Gg: AZFdTZfhqu+nhm4hnDrZTbhvMl+JaCz6uM/efnnflyJpTo3GHSHGkQiCLUVTFcY8b3a
	jdqGosjFlXasUMicMjecXXfxYm19VSsMKhO6hTS0cjDIIf5KJQaHkoGCEhf4iOs5te5Nsb2jpA2
	SDExjpCHOgBs/t5TlhOmXnEY5kDjb20O21CxlAjV9JMV61JqO+YNMME6PkiAGSGbLiDl3fqlTjD
	Q1cv3ml13I631zyRr8sJp/mLwxoT2usq9c5tpbI2e3Dyh9sty8y+JHYIU3Ntzx8U3XSf58LRS4F
	NM4C+sYxWJ3RnoeOw44wmbNbJvGbihSIjDM5YYvRnAiRV78ooVQxKn8n71rsxmOfQ/DCAapHaAO
	P1PNdn72dV4MKZpH4tic6tGh5k63Z4hxy25Ht5sgPnl2pYGR50TGwyKVNPNHktXLrRNOKN5ESjl
	o0GT5aFvFVQQk+ri8PXlwe8hv8lwXtFnNUoyLVRmE0YkZ4/iEd/yCojVqbrlo5WqoDQO1sP0WY6
	Q==
X-Received: by 2002:a05:6102:3711:b0:7cb:bda3:27ab with SMTP id
 ada2fe7eead31-7db88c81c2fmr2949264137.13.1797193768665; Sun, 13 Dec 2026
 12:29:28 -0800 (PST)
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
Date: Sun, 13 Dec 2026 22:29:17 +0200
X-Gm-Features: Aa3M54r-1GGqhV_MiMNCU9pfaMDWiSMSvkjsHu1B4QGLLQjELAPx9sd5JcedR8s
Message-ID: <CAP_gZfJbt9pjzGnhb+K8Le1osVpZ_hE9WgLabapRNGShMRQZGA@mail.gmail.com>
Subject: [PATCH] Bluetooth: btintel: Avoid completing an exception dump
 without payload
To: linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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
+       struct sk_buff *clone;
+       int err;
+
+       /* Do not start a dump unless the exception payload is available. */
+       clone = skb_clone(skb, GFP_ATOMIC);
+       if (!clone)
+               return -ENOMEM;
+
+       err = hci_devcd_init(hdev, skb->len);
+       if (err) {
+               kfree_skb(clone);
+               return err;
+       }
+
+       /* hci_devcd_append() consumes the clone even on failure. */
+       err = hci_devcd_append(hdev, clone);
+       if (!err)
+               err = hci_devcd_complete(hdev);
+       if (err)
+               hci_devcd_abort(hdev);
+
+       return err;
+}
+
 static int btintel_diagnostics(struct hci_dev *hdev, struct sk_buff *skb)
 {
        struct intel_tlv *tlv = (void *)&skb->data[5];
+       int err;

        if (skb->len < 5 + sizeof(*tlv) + sizeof(tlv->val[0]))
                goto recv_frame;
@@ -4178,14 +4205,10 @@ static int btintel_diagnostics(struct hci_dev
*hdev, struct sk_buff *skb)
        case INTEL_TLV_FATAL_EXCEPTION:
        case INTEL_TLV_DEBUG_EXCEPTION:
        case INTEL_TLV_TEST_EXCEPTION:
-               /* Generate devcoredump from exception */
-               if (!hci_devcd_init(hdev, skb->len)) {
-                       hci_devcd_append(hdev, skb_clone(skb, GFP_ATOMIC));
-                       hci_devcd_complete(hdev);
-               } else {
-                       bt_dev_err(hdev, "Failed to generate devcoredump");
-               }
-       break;
+               err = btintel_dump_exception(hdev, skb);
+               if (err)
+                       bt_dev_err_ratelimited(hdev, "Intel exception
dump failed (%d)", err);
+               break;
        default:
                bt_dev_err(hdev, "Invalid exception type %02X", tlv->val[0]);
        }
