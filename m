Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305939;
	b=gbqM8NEWW0I5lMjm60mPNkmFDaW0qShl/kkrYqTxjREczKhp6N9mj5PVWODhrUY5GQFK
	 gm5L8OsgGM9uTNH6Lmyr5HPNCDTS8M07v4Bq6Fay6+WPJ8FTwJAJ2yaJGvcW5STDqFoUz
	 sOr1qEpgaXV5Atrl0YIPJLFM4QSJ/WZfDv83npd/Ly6PbRGaXsz/yYrZQM68eX3OoCaet
	 og11/o4roxGDlsgBycoV7o+ZFbPvlqZPcianaGhCrI03cTdB1GSbaIITUlt5uAYIfaWIL
	 eO/2sne4yT3dch9pcM/0Y23byvkVnEULb6Ado2pFTC71952jYLK6OKw1rEkIx1rPM/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305939;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YxSVQRG6Bx7Ixc6n39TqSAAwOCG2ipoA7vaEo4RQo0=;
	b=uuEzCdDwnMreap/ZE6zAlq+iZM3hQX+ireXznpP5hOmWrJtVTCg5C48f1rtKXfMkIBz0
	 5IKRrM0+HwURA1v0XcKI4pInqg0E2hL+38wMRGvjZOs8517DTab2N2EkFJ5jBG/FDjRPA
	 Wtj/+9bAmHD5wRaCNI9R0t5o7SBpNLINuEpwzfS8nSie9alM40qc8QSo3FxVkr1yQEYXO
	 to+aLC5jznVC4H9Vwk7chvIUhSmXnfojGQvdW6uIFi+wfGkp+CwT+2u1wQ8GgxTnFPp0V
	 s042tK+KQnEaNIFmoY9OGTbtGOsGiPDgitY2t7cawIGU55yL703986frfszF02t1VdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N+iZYVBt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G7qCjDRb;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DEB606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DEB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N+iZYVBt;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=G7qCjDRb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796305939;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/YxSVQRG6Bx7Ixc6n39TqSAAwOCG2ipoA7vaEo4RQo0=;
	b=N+iZYVBtpWHxEjenBl1HUIpfAuWTIxlHFWEqbG6QbP2MblOFi+nlnbWM+x5nSU/Ck+LSec
	JTNbW+zJ2i6uEb44HPTdXFkq7w4fvQu6EJjLoWI7qoDmMNLZVlo0e5aWKhwh/xpPFAs08v
	aMblwh2uJIyWZyONGzzNUmlc/uWKL7g=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-592-WfFEYnGTNomlGF45k9IuXg-1; Thu, 3 Dec 2026 13:52:16 +0000
X-MC-Unique: WfFEYnGTNomlGF45k9IuXg-1
X-Mimecast-MFC-AGG-ID: WfFEYnGTNomlGF45k9IuXg_1796305934
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb8ae35aeaso120154835e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796305934; x=1796910734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YxSVQRG6Bx7Ixc6n39TqSAAwOCG2ipoA7vaEo4RQo0=;
        b=G7qCjDRbBG1qzYcbtnxm4HicRD6r1ZsF2/Go9FP2rZ8sCy2VpvRrPI6NbxOJbUmlf6
         TrZj29XcaCsdpTqcaxFGCsNgzzYUNKpyTbi7s3ZstPJVp18NeW7+cRBG8aSoQxpPsOOU
         w7wOAMWE2SijguY9xE2SUXjuXFRPPrgs/OF2zG+WsSvKqzv1i7lC2E+1+RlJ8XFChmDC
         BFaFRPQ6ge3TRiag69rIx4KvL9aalaLBXU3VZrUJITC6vywAuCApWqnI1InHaNo/HUCe
         I1M1mMMf2bP8yAKq7QTDZZdKymOtlBR82nAIkpZhe5BPgJfB7uKiatheCnk2PcnWjPKL
         oysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305934; x=1796910734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YxSVQRG6Bx7Ixc6n39TqSAAwOCG2ipoA7vaEo4RQo0=;
        b=FopmA6pf8VeUIFMAKHRFXu8jzr74+cz0KQfCbRboqBXpWCebmn+V32px3snzVOoAZc
         AiP32N6JXLiVdsgJi6ocANJ2CF+Sh31bwLZmIfoJnZtxD6padJb/bG+A8MM/3UAjm3nZ
         Oh/By684mZUAVCRnkMJdWAnKCr2YCHf72g2/6cX6EEzXGx+X8gyce2S3WOcYiUEevsjJ
         re2EdApn0GWsKHAuksgiR7a+UwHrkBgkkq13UNjLllcxnfawx9UHSgG5F2+wjySENNeh
         H2ZuNUnq+aEm432wZHj7Y9Y9yTQtJygrKkkEjO3aFp7Ja3vHPSLl7tH4O/F4288fQIOE
         lqsA==
X-Forwarded-Encrypted: i=1; AL+hErFt8gRBvG60I8m9mouP0oY17RBObQtG5FRN577MpS81K+iG0gKPoIesR9Vq8s6B692q30iLabUreSLO8Oo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rs+IPxgonqkbYvZdR3vu5BtuRikmefKvugnBIJ5anS4Ytygk/
	kO0rTeff64xnMZi0ZtSEUct4mgV5wU6utU7/dvUo9PT3DQRVSHxZFrstfoLDfe+xJr6v3v08VZk
	fwh9/GMpaayLVSUIdQ9Y9cYfOxiGjn5Mt6K5Zr0hwYcJZ47RGJtBnHVhO13lioaAP0w==
X-Gm-Gg: AZFdTZdSAY+RKEXZjw3trEt/EqCPPNzsNzEeB8HOWR0RNezjuqlpmMjMBxRmfgMuqRt
	FgA/b0BjCGdYSJaI0Ss01ZXzGG6PmBljkkx+jNlc4FTPU9JFACxcm5XcsiLUIov9UmoUG574Lmi
	JddhW2NrgfsnKL5zQONcZCe6gnZqTfHnWmGfmpinxexC+VX9eHsCs0XW1SsdVf/94ntARvKJpF+
	CYIvsNSwIasH3Zt3xFD4f7Oi2iFAW+Iu9qMU5LwkKuo+J67Vxr+6I0so9MmoeVCFq9ZdM/524vZ
	KnDReoIBFtPrCHRPgepJddZwmZozaJKa+/n4SNe/N6ti+QdmQxYTHcY+wYxaFjAYO3ytT7yeD9x
	9R2W2/z8WC7PijjCYqKgvqq94V1cG8drr570bOMaMMDFX3UHgXnd3WAps/jQFEQyorFuv8J9cDO
	rcRqI=
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr1075172375e9.11.1796305934462;
        Thu, 03 Dec 2026 05:52:14 -0800 (PST)
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr1075172015e9.11.1796305934152;
        Thu, 03 Dec 2026 05:52:14 -0800 (PST)
Received: from aconole-thinkpadt14gen4.rmtusnh.csb ([216.212.39.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c77sm83974435e9.2.2026.12.03.05.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:52:13 -0800 (PST)
From: Aaron Conole <aconole@redhat.com>
To: netdev@vger.kernel.org
Cc: dev@openvswitch.org,
	echaudro@redhat.com,
	aconole@redhat.com,
	linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>
Subject: [PATCH net] MAINTAINERS: Update Eelco Chaudron's and Aaron Conole's email addresses.
Date: Thu,  3 Dec 2026 08:51:26 -0500
Message-ID: <20261203135126.3842055-1-aconole@redhat.com>
X-Mailer: git-send-email 2.56.0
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

We will use our ovn.org addresses for future review and discussion.

Signed-off-by: Aaron Conole <aconole@redhat.com>
---
 .mailmap    | 2 ++
 MAINTAINERS | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index 21af99838271..aa2b1f37b79b 100644
--- a/.mailmap
+++ b/.mailmap
@@ -11,6 +11,7 @@
 # Please keep this list dictionary sorted.
 #
 Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com> <quic_aarasahu@quicinc.com>
+Aaron Conole <aconole@ovn.org> <aconole@redhat.com>
 Aaron Durbin <adurbin@google.com>
 Abel Vesa <abelvesa@kernel.org> <abel.vesa@nxp.com>
 Abel Vesa <abelvesa@kernel.org> <abel.vesa@linaro.org>
@@ -301,6 +302,7 @@ Drew Fustini <fustini@kernel.org> <drew@pdp7.com>
 Easwar Hariharan <easwar.hariharan@linux.microsoft.com> <easwar.hariharan@intel.com>
 Easwar Hariharan <easwar.hariharan@linux.microsoft.com> <eahariha@linux.microsoft.com>
 Ed L. Cashin <ecashin@coraid.com>
+Eelco Chaudron <echaudron@ovn.org> <echaudro@redhat.com>
 Elliot Berman <quic_eberman@quicinc.com> <eberman@codeaurora.org>
 Enric Balletbo i Serra <eballetbo@kernel.org> <enric.balletbo@collabora.com>
 Enric Balletbo i Serra <eballetbo@kernel.org> <eballetbo@iseebcn.com>
diff --git a/MAINTAINERS b/MAINTAINERS
index 9336fa93ce38..9dfda6cf2ba1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -21109,8 +21109,8 @@ F:	include/uapi/linux/ovpn.h
 F:	tools/testing/selftests/net/ovpn/
 
 OPENVSWITCH
-M:	Aaron Conole <aconole@redhat.com>
-M:	Eelco Chaudron <echaudro@redhat.com>
+M:	Aaron Conole <aconole@ovn.org>
+M:	Eelco Chaudron <echaudron@ovn.org>
 M:	Ilya Maximets <i.maximets@ovn.org>
 L:	netdev@vger.kernel.org
 L:	dev@openvswitch.org
-- 
2.56.0

