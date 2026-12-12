Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113801;
	b=Zr+5qkyMplNMuFhUvmCsGqRTswYOAg8P4rw9WfNgiW8sbzNALdJHa5CIhk7KYbtEzqvI
	 XT+Ys0ZqmJHC8QRg0AUrrAaEgrrPKycX25o9UcHMmrbtdCrj364nonpQonQWoCXYn/FEm
	 FDm0MwSzpYLq0w7ua6alzHo5Zv3I3Qhp/Wzw9NQwRUaKtsuEG0v69y1aHw7Tp5LHvRMYo
	 vSSlxCoZVVjUPZF1mMJ47XB+Bqal3iC7Q+cT1yugc1egMrHu379wWWZcY6/Rg983+kD6r
	 3lD3JC3DA3j+fAI7oegivcNrRJ3PUbw/LAAFZK68BE1wUc3L2Y/mYoy1KVuyu/MBCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=;
	b=o8imb8XShkr8jV4++5SAajNdghpNq5iUsb6L1IhFNGvohB92J1divu7SuxkdPDQ6rrqT
	 SzNnwQ0TLFvkbtt8kUZZo5g9wDS5RBhIvYl3oHilZuE0XuhIvyNwULtP3rxCvPXUIcVuP
	 TII1PmdXXRqMc2DxAazn6179FnigHrOdxgYomNbQS/O5tzezvIJ4BnFs59meRSgxe97yF
	 +6wpJ+pkEC5EcvyIgzFzuwSKP8WMWfELImiJKGhvPWRr1TrTB9NhzWl+sO1Ohl/Q5Qxfh
	 GaM3GuyEM0SLU+/PUbGsW8WsCtUiLwWmkKUj1YmiQk/M5zfxnaWeyra6BI3AGLr0TBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oN9S5fXO;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EDF606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67EDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oN9S5fXO
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2820726eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797113800; x=1797718600; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=;
        b=oN9S5fXOBDHYH6Xvrb0YNpQ9hXz2uZRFxxA+Ea+p7stVkrcwphhPJZtETDHnbtu4he
         /B9syfG5hSw1qjIerBxwkwwiKi9ZqdPg6qge4erhrBIaygF9e9pqRr6BAjuGEZPvRvKf
         R8vHlBgXIIiQwcvKnp4S+ynNfqcpl9W29CeRRbk/qhH90Xq+23YVvh3+Twl9q3Ddk0f+
         i/S1yuBXe2o0gjPNIDKj/aqiaHsjE61+ruAHA6OPlkDH6MQjWBC3llyh5E5nO7rVRmpW
         5HC/xmIlnCogS8QQXIzTYeKLvs2kNZqHCGXylrziwixtcV+OQNV3CixyP5RA+ppS/Ys5
         QGhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797113800; x=1797718600;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRoiVttAdAnZLXPwWqo0tM4KI8SELCPhEirZpn6RMjg=;
        b=MK2qiNe2o6YJDPww/iTSje2O93MTPKuVKN6iZ113nV5sL/P0PficikZN6uFgcH3N8R
         im3lPzwktDJIJYg1xSfdWtuhpf4abIG4ZECtw9sIt7/EPYC4f8tyPDo6/q2VGDFlZEuS
         0ZodCe67jtxidHLvAfT16EpfiW8Giw5RWquZhj+zdTgvJ3si8dftZVXz4iOIzNpmoyyo
         C/fjVKgszMUzfHEYGfBq1K/XCJsNLFv5r+OuPV72MNr2Am2252UH/7Dfjg2HdJ5nyAfO
         WIrki8nsP9ZWZ3qBCt1Y0M7hx+Q8jqagSxqNRZDGbGAhUyjBtMURarpZVKqASISxTTKZ
         9rCA==
X-Forwarded-Encrypted: i=1; AL+hErFFSWCYPQiT/TRl41w73IhQ0PQeLCEWRNpNM8ipRYSB4L7F0dzbq1PWeoyIWaoCxWMM16Mv+5YWgwrMKGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE//aU/v3UE9mGQLOxXXapPWfIJwVPoRpl7OQlTIchoQTc442os
	fJGmjTZ2ZaV7s8q67uunQCDwMX0W/IrousefuSpZ9UmL6P9b5gf/3nxhObDMpPPPU06g/9LX4vp
	qcVRPP0/5k/J5yrPw4pOw7A==
X-Received: from dybun13.prod.google.com ([2002:a05:7300:f3cd:b0:383:9b3f:7909])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr3109680eec.10.1797113800182;
 Sat, 12 Dec 2026 14:16:40 -0800 (PST)
Date: Sat, 12 Dec 2026 14:16:36 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212221636.2988785-1-nilayvaish@google.com>
Subject: [PATCH] KVM: arm64: Avoid page_mte_tagged() on hugetlb pages in MTE_COPY_TAGS
From: Nilay Vaish <nilayvaish@google.com>
To: maz@kernel.org, oupton@kernel.org, catalin.marinas@arm.com
Cc: fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, 
	suzuki.poulose@arm.com, yuzenghui@huawei.com, will@kernel.org, 
	mark.rutland@arm.com, yang@os.amperecomputing.com, david@kernel.org, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Nilay Vaish <nilayvaish@google.com>
Content-Type: text/plain; charset="UTF-8"

When KVM_ARM_MTE_COPY_TAGS reads tags from the guest,
kvm_vm_ioctl_mte_copy_tags() first tests a hugetlb folio with
folio_test_hugetlb_mte_tagged() and, if the folio is not tagged, falls
through to page_mte_tagged(). That helper is not meant for hugetlb
pages and warns on them when CONFIG_DEBUG_VM is enabled. The tags
returned are still correct: the per-page flag is not set either, so
zeros are copied out.

Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
use page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on,virtualization=on) by reading the tags of
a memslot backed by an untagged 2 MiB hugetlb page: before the change
the warning fires; after it there is none. The tags read from tagged
and untagged hugetlb and base pages are the same before and after.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Reported-by: Catalin Marinas <catalin.marinas@arm.com>
Closes: https://lore.kernel.org/r/axw2cp8WM4Pohou_@arm.com
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kvm/guest.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index ba4570c52a91..941d40bc20f6 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -1045,9 +1045,14 @@ int kvm_vm_ioctl_mte_copy_tags(struct kvm *kvm,
 		maddr = page_address(page);
 
 		if (!write) {
-			if ((folio_test_hugetlb(folio) &&
-			     folio_test_hugetlb_mte_tagged(folio)) ||
-			     page_mte_tagged(page))
+			bool tagged;
+
+			if (folio_test_hugetlb(folio))
+				tagged = folio_test_hugetlb_mte_tagged(folio);
+			else
+				tagged = page_mte_tagged(page);
+
+			if (tagged)
 				num_tags = mte_copy_tags_to_user(tags, maddr,
 							MTE_GRANULES_PER_PAGE);
 			else

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

