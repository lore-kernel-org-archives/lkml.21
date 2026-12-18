Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616583;
	b=Rh1sjqNtuOSX0gFufmcOm4RIKxOoDPkOTwx8PYiQ2kYAo8JH8yuh4+CmhVKUFmaGsMvc
	 qv5QzBMpHHJNQVFWvkOZYG4zSUx37EMShv9WDM+FCMh13Mrtt2bdkxkqUTUeDHv/+lXGJ
	 zZiXEPvavwx2whZpyyAGa0zXHXNIvkdx8aEsvOwT7FtTaj8XlpXzUZXr29hXfwG7hz47U
	 P8lSodw/JHfWDvrhlisL+amdD+P0oDSw9c/ITFjZrKOaFKkWnMb5wjRnOiRs//ZyKnAPz
	 xoX6Vuneuzgymr3UBCAHDJSvZrTtHEyeDGX5ZG2MiIiTnk8o5RSmHnuKuXAHXXlgXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
	b=t4yEJFn6cNlrCZ9AlQB/+bJpk5WQic4OrVgD1db7M7vre39ZDcmRaskP4ERrKTGrP5lK
	 MSJbv1blWo9FNZeQCKItp/WPaitPyeKamA3IZ2x1JN/911QloIySI6NoyJR2yELof+0sh
	 5Q3VDkBSL1pg8DEgjNfvKguQ77GbyMqXD1Xy+pnmWFFCh96VZM5pQbCG5k30KkNrvVnzq
	 APaARTy/7hxtFGGx3BSj+98Gv0XQCSOa64ZYxdObeOz5FGbChSZwmGMvfN2DyUmgoEwU6
	 MNs9IW7bVaBkrvY/Ph64z5D/5ybb6OzczRH82gVNx9ZzFR5fflZ/3zqsDvWAX+7Yd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=af334h2e;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E059606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E059606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=af334h2e
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce138f05715so2359495a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616583; x=1798221383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
        b=af334h2elul9da9xWSfa8vcSZTrxcmJozR5odZfM6hY21Qk81n4lcIoYquN219rIBI
         JDqDfcsY3tSdojtS4GGne2C+VS/wwXeftnM46I2+FlVrmKaLPhkcEibQq1xRuOkLvIE8
         TiYe7kSRpPPM+sMxXm9Qk61Pw/WzXDA/kTt9Zt751HK0d9b5Ow55l+AEtUnzfpqwKaYc
         Ff+asAv9ZcjIX2Ivl+k8ZNsPXbmAPQIpkGKwHrNVw7lt7Y9xZ4b3gmdCFCBOTizjlUwZ
         kKFClJu4IaJ1Sw6CkLyJ+bHU9x4JjsiedNZlhl4YdtDLtZ0TKZ2AxgGfykYPCxIUpieY
         aewg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616583; x=1798221383;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLydU4UdbpGctIAKxNsanRj3iSquqfPeHa1/lV5jI88=;
        b=Kn/mXGAlZIxl1hQBX4gP65S0HFBMNqwN3U+pCm20NW6HkOw17//2bOP/5rXT8d3wJ5
         1BFgeuBFoXC2NBJQsoTGeVtOVOYIOGwbi1sbWIFbLQdkQBS2T7xmfeuEmacZDwtMm7bB
         c8Kq9TdRCEwG2RDIA55SQp5VOxW2i3FxuKDdv2qQU/ivKsuungBp/dAG5iItFG35/bwZ
         Z570Jyh+FCsajhwC+mhCPxn6R4eckuwq8l+en3kdyjMkV3zU4VOmIWeuohUUwNe8XD/+
         pQY3H++F1IawrrzNG0ueA5Q6K4Obwt/3g//4iDOSTLOkyFCiE0abE76vgOzeGAw3kyuC
         bx4g==
X-Forwarded-Encrypted: i=1; AL+hErF8Utm8FHtuYTnpFLQErGvrrVmz3zEDhyK+eE+hPGccjomUNw25RdJxB5FVcPVBqp+vNDbzZmXxVECmGYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFmR344OoLh6+pxKY9B7H7u6IBJ9KUbiliyjAej8BLJDVjET4q
	w9fGVFsaIzq/tURIvlbylgIFg0DAnaXud3FFqDoDGzXQqw9uzxtOwYZGGCqHkRlwlOozESNV4/O
	1BfrLzdJ7I1ylyYjvflzuFFHku8AARECtlA==
X-Received: from pgckw10-n1.prod.google.com ([2002:a05:6a02:8d0a:10b0:ce1:66cc:4350])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7d9c:b0:3e2:b561:2b23 with SMTP id adf61e73a8af0-42b44ee3c9emr3348054637.18.1797616582883;
 Fri, 18 Dec 2026 09:56:22 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:22 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-1-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175622.1886383-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 1/3] PCI: Add PCI_VENDOR_ID_PENSANDO
From: Priyank Rathod <rathodpriyank@google.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, 
	"Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Brett,

Patch 1/3 looks good to me =E2=80=94 PCI_VENDOR_ID_PENSANDO (0x1dd8) is in
numerical order and the existing pds users already include
<linux/pci.h>.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
