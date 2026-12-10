Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921474;
	b=HCIuoVXcf8LF3XGzMuzUDuBQpA1CDb/xoyOPMW7trwuCBjpfiqiRSMrQnDyJVeJ74NHu
	 IUdB2yYjZyQvjWXyVsRGzncZyd7sA2fJYLPpYu8880bQBLWqNGHRZsg+H0ZT0SjbE5BUh
	 gn/iMcsKbx067kGyBWO7JGXqWr7pg9+yySKMO7iurM1w0bXo+ujSa6zLsaST4xtl9OTRR
	 EdozKzX3dITdZOrZoCadH5DWKQXl+hU1rtV/3J3VPY78doakrDBnEqtNORCsGrtdGsbII
	 a+FaqiqBXYJ9w6D+yrRCat3knBRZHlo/nEXdnzAbNmiRfC7C3hB0TwsD2buKshd3xgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
	b=d+/JSx9dXWh08dOI89Lgs/Uzk2mvv2Og0OghrYga21N98sYLdh/s3du0opref5S17GVL
	 tk7qv3j1Br09DyIALzJX79F2unPQNboSM0YtqXmfG74bGNud0xGn1YNVPHBcHUXyeZg4x
	 JWykiUETRHafPdPpfDKl5wtnT4hJ7v2I9AsQE7uh11TSaI1SOia+JEhYcX9iJF/YaodBH
	 NzN9PkBRojYU7KNMvYQNpbYF4HGyQibMStw/7lF4RM+w7tsLAmcA90pM3edhM7pX0jjjn
	 13iH71QhnKJV27eiufY/SeBDueUHEg/f6dcjfUDZfBj5hqIfWivj0nJ+luIiRuXEBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="TPsd/+6u";
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F490606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F490606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TPsd/+6u
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce16011b004so1143294a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796921474; x=1797526274; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
        b=TPsd/+6u/Jf3acILv6YRB+iW3mVVAkIevIuscpTwhz5ARwuaVL+NVxgNrzCOJ0l+a5
         HzqqE09ZpyuNw0Sl7s30seeGHmGrZdipAroyaPrraDd0J8sorWdgATtq8ofuhdMGU/kI
         +/EpL5EkDXDHRwrNXJbQm7CiUDqAW48rptiuLbkiS7n8NgP5rXCYDSUMOS/CskCS+65P
         hwVCicbojkeoz14euWQz6R0BO2/dSF31sqrfXi+kIW+Ic9oG5uU6AP6JWILZbw3X4ITE
         z4dFAC5vUMO+Y44pFBeBl0mUY5GG5YI2w9M5jJWK6kOFtGWX/DRQeR/oXYLNY9hDiCIO
         TWYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921474; x=1797526274;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5CAd308207rzool7aA7z8VclOQXN50kCzoEMtGms5NM=;
        b=r2Q32HcosGSieuuvciqD9Lwkxc+bGGhGm2CUyjpY0pkywdJCP6kPGNFHSVoZXQ1ASZ
         5daMLU+9KJcpRH3oEtlqignYeRAMThC8XaTSSCf5G5n7qhjT0klAXv9/tLMTK2nrFpP+
         U04Qj4s3wTWZpal1YPnoPdiOYxMVZlhPfLdqMyFqLNGqKiAbtZQhaT7jt1WU5NAQdXEQ
         5KVw4SQ3w722f7WeENSlyL8lVLPq/o3tE1bD2v4BjLBcONa7m3+Asp1VfWl0luOlOi1L
         nbLMWTFXc3IhzlyO9IiIWe4Hqm5wt1hC8/AKECyaz2oH+c8Rxen273JjJgIyaw8enrlo
         gxmQ==
X-Forwarded-Encrypted: i=1; AL+hErFbjt8ul/lQYI/l/Wguy5TCupH26yTNE8x4nW62homcQ6m0ssSSZa1jFDN6YnEJ/KC0e32HQ1YAXgS5K58=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DKjSdnvGDG3FT0uUrFhcaeDtg/O+Sp7tNb+QlUvpdSHIOm343
	YY8+wlrSvfcisU03HDxB0v0bw4mcziSZ+KMovLC9Y27F95mdxUnJIEDfy3UmQYkMftd1kfju+yX
	WDeFHHn9kNBomYntOIdZv64mSZQwOacEoPA==
X-Received: from pgca11-n2.prod.google.com ([2002:a05:6a02:638b:20b0:ce1:754c:5d07])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3282:b0:40a:4e99:5aae with SMTP id adf61e73a8af0-41db15d3572mr2695685637.27.1796921473300;
 Thu, 10 Dec 2026 08:51:13 -0800 (PST)
Date: Thu, 10 Dec 2026 16:51:12 +0000
In-Reply-To: <20261125-fix-aer-mask-override-v2-0-fb5931dc9462@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125-fix-aer-mask-override-v2-0-fb5931dc9462@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210165112.3373872-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 0/2] PCI/AER: Fix and document aer_inject's aer_mask_override
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: helgaas@kernel.org, lukas@wunner.de, 
	sathyanarayanan.kuppuswamy@linux.intel.com, ilpo.jarvinen@linux.intel.com, 
	dave.jiang@intel.com, prarit@redhat.com, ying.huang@linux.alibaba.com, 
	terry.bowman@amd.com, corbet@lwn.net, jic23@kernel.org, 
	danielmaraboo@gmail.com, linux-doc@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bjorn,

Gentle ping on v2 of this 2-patch series, which incorporates the shorter
Patch 1/2 commit description, the blank line in aer_inj_read_config(),
and Daniel's example update in Patch 2/2.

Both patches still apply cleanly on top of pci/aer and pci/next, and
passed Sashiko review with no issues.  Please let me know if anything
else is needed to queue these for the next cycle.

Thanks,
Priyank
