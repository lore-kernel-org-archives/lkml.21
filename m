Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522242;
	b=nBXYcrMVpnAZtB9PTUvGhZuHo2sxmra2WbJRWsatK6zrLWYhQvrEH/3XMWRwivhMUsw4
	 CEK86uakKdzpFhIUMMKfe48jrk9lzrF6bk/5xVG9sEh/mHhzLK+mm9aFM+Zl/Cs0WWuSE
	 0LXyi5LfJ0Nf7UHIGjG3shnjenj8OiV8AYAYCfWAo6V1STQY4i3FPzKNMzIM3MA2KoebP
	 SXOLg6Hw+Dsxivn08SJWVE2OAxf0SFLD9QEyROtwNPsoMg41SrmgOX0Uwh0BU/F4rZMXT
	 SsNUa6rGoIWra10TyQRMgWiWXPPQsSxrQb2+U/6XGWo4xKfvOlrtpJr7bJ2BwtmVsGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522242;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qgso2FtPUcwRWsAKcbnf2XqYF8x/yn9xWXLIn+ArHeM=;
	b=h94xSAvrnacBZEEgEqmtIPXOgdk3YT9fcuXrxn1H26uO/3RzvjgjQteYYOat19njQB50
	 XZLQepFHw9/ed1hcpH2uDoixd2z8Ng9fmiuXgTH6BKAziwqRFfOS5pIT3xzRdWtjIs4v1
	 y02pnmhUEpmjyQSgsVT7FUsFWejatKwYyVFxC3O3v8HVuDytNE3aP/MQEus+VbJ0VjKax
	 RMKCK55jTB6f5BFvjDVC/DDu1jsmqji20TpLUdPaYgoC//hRPeFIyP7BFAerU4xgsqGfS
	 3NQz6N34NZZg4qEjFZwbfS4cOi3M6nMTfqPDo4PvOXI4k0OeDkR5XzemP8niXYqeLyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZiEJvLSH;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mZjZgg1z;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4419B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4419B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZiEJvLSH;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mZjZgg1z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797522241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Qgso2FtPUcwRWsAKcbnf2XqYF8x/yn9xWXLIn+ArHeM=;
	b=ZiEJvLSHqPuY3H1WkuOWMLRmmJ+g6LjElII4nJXX/x+je+qYia7HNveCtaqR6nZvpLyp+n
	Yew0yY65CcSwXiOlGAr9oFW/0KNKE3PJj076oy1j3YwV8oDVFCuIGfrk45g65kFKpCcPla
	5LzsuCWvMlobMrNaGuSAtIBZuqHqC9A=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-63-6oc2WTMQPSWYZvsmjFLIhw-1; Thu, 17 Dec 2026 15:43:59 +0000
X-MC-Unique: 6oc2WTMQPSWYZvsmjFLIhw-1
X-Mimecast-MFC-AGG-ID: 6oc2WTMQPSWYZvsmjFLIhw_1797522238
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4dddb4066baso924030f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797522238; x=1798127038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qgso2FtPUcwRWsAKcbnf2XqYF8x/yn9xWXLIn+ArHeM=;
        b=mZjZgg1z/kJuxK2mIJU5G2EMB+jMzL16IT5WfJ9PJzz4cye5Gc4k2el7WmrG1bS2s4
         36PiPs7wmo1p99xQaYfEDBAT+kpake6c2AuAwNQvwZMBvcruWEBIwu9FN1btYNOTYYwD
         Plj8Zs5rIDkXRolmUyg9eEQE2Ew9EvGuIP+37rArRr88iOYO/TMMv+h2lTWn5LwVYov0
         890ooK9yL2DkMlo6JP1rhmO0YTOoct9khj0BzL93Juu3WCogw/4VLnkrY26aSmoEVxxa
         jzfJBahtWj+OwQ1GsGh9S1cYoiJz6iUI0ReBwgJE1xl8gZh6gWaoY3I5SVhaonNEtk4A
         pvng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522238; x=1798127038;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qgso2FtPUcwRWsAKcbnf2XqYF8x/yn9xWXLIn+ArHeM=;
        b=xBNFkKtRkI35JIaLhtBCd4FhD1O5xSnv3GaODU1WzlCHoRIepPrWQag5hpmHoY3PsL
         gh/BMJFvBRCvpSQdX7RdUV4hCHmEAzFjbCYPgKw4PdZfGYS5p98Jwr1wJhJ120N5A8r+
         Zw0APfIJ5QOygnQ37vYMrpLeDUiqvHFdG6jgATqcjp06ef5hwJmjg8QRKuv0w36I3rbO
         gWXp0exGq7YOPsJlS/HnoQc++LbkLzH20ps3shR53QodNAOuZMy/K9mZHuHDC92LISm2
         DIrwhHLo1V7rhlIqAEc7z9KWAMhdizE1FufiyI6s8vjmeGNDVrCAHHznSCcgI8KZ6S0w
         4ASw==
X-Forwarded-Encrypted: i=1; AL+hErG+msOuibJSWljRxMRZJ7GVoXlmunPyt4izf2fAxUrHplvxHXJgwykk+rY8B8pu/rNpyV0yZW6tKk44yjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMHHidEG2RU3Xt9l6ZDNW0ZyrduJxCSxc4E+L5yxjUnJalvXm7
	X8VMnlluCXbHOl1kKezNwxwIGQiU0kXpiwhxvCNVgHTVM5G1kkKPQM0P5+kstPkG1gn9R/GFFof
	PMELJEa1j4+v4nlAAmocXebKbVjicoZ5J1PF0AmTR7YA8VlvuQZKqzjan4jn/Tmk01w==
X-Gm-Gg: AZFdTZfdSPAkTL8iDGQQUO50eh/kO2qB/YVWBQGDK+C1U5NPolAxdOaFJCIyZ7LAcXG
	cGsRZk+D3tBBJOMBCheIekuDUePid6XN8PqMJ0sWkG7tqBJXal5tGIY+serDym75xbVW0c569IP
	d328oPzs2WXyQMqWYPJ1L08/RZ95U6MWTYGWg5j8KNQ8apv6bfIeexarT/X+vgPbmwKpzjYRvSO
	6P45PFluofu+byCgCuBihcteYRREvuH4SlctL3CxoSiaXM4DmmaCtoJ6tuAS+WiH9y+DqWcMQeu
	RHEvS2bvi0QE+QreMPoxQXooPN6CUygi7oj7fBdbs3HgjICV7LyEhrv/VFMJWyp1aByghgkIb29
	Tro813xSUJCV/0sHcCaV0KFVfon5ylHoH51Edyz9MPRqIO+TT2lQ=
X-Received: by 2002:a05:600c:c08b:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bda2c51d6bmr6538935e9.14.1797522237781;
        Thu, 17 Dec 2026 07:43:57 -0800 (PST)
X-Received: by 2002:a05:600c:c08b:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bda2c51d6bmr6538505e9.14.1797522237313;
        Thu, 17 Dec 2026 07:43:57 -0800 (PST)
Received: from stex1 ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm264247605e9.15.2026.12.17.07.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:43:55 -0800 (PST)
From: Stefano Garzarella <sgarzare@redhat.com>
To: netdev@vger.kernel.org
Cc: Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kernel@vger.kernel.org,
	Stefano Garzarella <sgarzare@osdev.it>,
	Stefano Garzarella <sgarzare@redhat.com>
Subject: [PATCH net] MAINTAINERS: Update Stefano Garzarella's email address
Date: Thu, 17 Dec 2026 16:43:46 +0100
Message-ID: <20261217154354.757047-1-sgarzare@redhat.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stefano Garzarella <sgarzare@redhat.com>

Switch to a personal email account.

Signed-off-by: Stefano Garzarella <sgarzare@redhat.com>
---
 .mailmap    | 1 +
 MAINTAINERS | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index 3b79640629dd..d36287764991 100644
--- a/.mailmap
+++ b/.mailmap
@@ -929,6 +929,7 @@ Sriram Yagnaraman <sriram.yagnaraman@ericsson.com> <sriram.yagnaraman@est.tech>
 Stanislav Fomichev <sdf@fomichev.me> <sdf@google.com>
 Stanislav Fomichev <sdf@fomichev.me> <stfomichev@gmail.com>
 Stefan Wahren <wahrenst@gmx.net> <stefan.wahren@i2se.com>
+Stefano Garzarella <sgarzare@osdev.it> <sgarzare@redhat.com>
 Stéphane Grosjean <s.grosjean@peak-system.fr> <s.grosjean@peak-system.com>
 Stéphane Grosjean <s.grosjean@peak-system.fr> <stephane.grosjean@free.fr>
 Stéphane Witzmann <stephane.witzmann@ubpmes.univ-bpclermont.fr>
diff --git a/MAINTAINERS b/MAINTAINERS
index d32831da7c9b..26639c9d4acc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29627,7 +29627,7 @@ F:	virt/lib/
 
 VIRTIO AND VHOST VSOCK DRIVER
 M:	Stefan Hajnoczi <stefanha@redhat.com>
-M:	Stefano Garzarella <sgarzare@redhat.com>
+M:	Stefano Garzarella <sgarzare@osdev.it>
 M:	Bobby Eshleman <bobbyeshleman@meta.com>
 L:	kvm@vger.kernel.org
 L:	virtualization@lists.linux.dev
@@ -29944,7 +29944,7 @@ T:	git git://linuxtv.org/media.git
 F:	drivers/media/test-drivers/vivid/*
 
 VM SOCKETS (AF_VSOCK)
-M:	Stefano Garzarella <sgarzare@redhat.com>
+M:	Stefano Garzarella <sgarzare@osdev.it>
 M:	Bobby Eshleman <bobbyeshleman@meta.com>
 L:	virtualization@lists.linux.dev
 L:	netdev@vger.kernel.org
-- 
2.56.1

