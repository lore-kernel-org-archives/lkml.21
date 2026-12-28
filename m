Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482882;
	b=edgnffVQ6xn/obqGHXfOMn/sqnBqWZEQBAfS4gwdMyZYt8DK7hOXL75XVX3IP00H7V9z
	 PGx+wIIQybHqow+A4Hju+sKZx1vQ9ZxE1JKt+xNREiTOYqmDuD6oIiSLDMVik4Tnl/F52
	 ziReS/oGCv14Q7uiDgTd2tjR3faVMoe8fLBKA9IzBIFLlAzyRfEAhrhKOQyf8p1TKJ1nZ
	 qFN4o4mx5ETS8bdiCeCHIR8e1JvwOM4DxrAvNYYFRXnUG25i2XAeKd5/OSQ5k6CCjCB5e
	 JW+UWNP76dEdUojHBq0a2E3832FkBc0KKiD10LPwok6hOXl4v0yh+kBUbtqSulyMdcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P6gr+b+599DoGURBYKCdo3sRnDd5r8SkACU16mcUbo4=;
	b=Q+H332DqXkw9qXau6y16wsiXJFyo8M9XMLn3PnicFEXbQntoLeZJYEGKpbKr84Mn1WX1
	 CdP2YmPzwM87NOG0JHk9U1iqrN2zai/57LLe0GmP/bjLue9EwjRSV/A2E2qYkBLYBwkwT
	 A1PlYSV+b+Q5/4TICtKaWUR5wHL1PPn+WNgsesexe3abBDYwKHMBTyADxLDd1WkjahXsr
	 qMQPNlYegF/Vn6pJtdBneJGyAErLcd6Oh3DvbQMPF0OEBWhWiqgxX3jnLWu3+I7xdQ+Ku
	 5MkcnWTcVIdznm9I9gYC4Po19WQkSpd8JqPX7HV8JpHbkwFiEDziEeDDrHicmZHfscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RDymjcJN;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F3C606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RDymjcJN
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso5815948a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798482881; x=1799087681; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6gr+b+599DoGURBYKCdo3sRnDd5r8SkACU16mcUbo4=;
        b=RDymjcJN8vfv6WZIPCWt7Ntbo/gMyKeewGDJZjXzdTsU/bIMDEfj1Za5oge9Pc5xDZ
         8CD6xGmxW+ouK5Uxi8hQuXTc6HB0bLvk3zGl2GG9/rz0RGKkaE29Kx5K26ArLesq0Ext
         MyKIw7lLm7qkgBQ6CHn7rRpwW22Gxg7l/JyoVKcSq0xufoI1756DsEdha65pRaQeBNNb
         THsf3s3qKn7dInVcTvw0dfKEdie3bQAV3IfwK4MpMkiopeBpFmCI1BLLfUi0dObX4+RU
         CyJKVfVD83QySs65i0OAcyS1jYj9AiQ78mwbyh5z4/56pyEXNzMf7xCeEO65+61gs6+v
         LvGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482881; x=1799087681;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6gr+b+599DoGURBYKCdo3sRnDd5r8SkACU16mcUbo4=;
        b=au+BY2LQztzraGhPqZXKAz9AtAeIfJwJp35vqlF8pvYTN6GCjONeeaD776Uf5eXlJi
         yo4rzbQKeQZINRD6M7nA3b1c10oyGE41CVAEOY7cx225LMla4h4b4eJ4x3rlkRz50k86
         zK70RY7lbEcWvHwMVjjKALi3lLkcv6tjNymbC97tuot52p2vM6XqgejSutOvaWk65zff
         +lryb9GxgNG6SML/3Ns/Pqu4bJPbzYpfLrBlQBCHHJoBFtNL2Nt41CPAVGB27vev6Ep/
         4xNCXjThMT0UgsGA8GN7e0ck3Z6L4RwhJLk66poOFyCeq0XaCe3QfpzPdfWtZuQmZl88
         zR+Q==
X-Forwarded-Encrypted: i=1; AL+hErFiuela5U9K8Bnm8lNM0REubwNBpjqhPARqJUVPCXVRLclh1hbV/yhK2yaO/4HXRBvDmm7DfOw80Uh19wo=@vger.kernel.org
X-Gm-Message-State: AB4q+uENuJuY/bsYNg6fF9M1y1ENDysCuRNZ970356mIv6kBCB5x7KSG
	9Kq0ALDZMYyZF+i674MHMB/n8iI1Bhqq9qFIQNDebup2zvTnUW3mNl293NcSZIUlikFF3KTgrKt
	n0qDPfFOSGo6k2FAoCDCwGTz+U8bJCqWhfg==
X-Received: from pgil1.prod.google.com ([2002:a05:6a02:8581:b0:ce4:58fe:ea19])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:c895:b0:3e5:904c:78d3 with SMTP id adf61e73a8af0-430e07e81a0mr18855182637.69.1798482880569;
 Mon, 28 Dec 2026 10:34:40 -0800 (PST)
Date: Mon, 28 Dec 2026 18:34:39 +0000
In-Reply-To: <20261223-kbug-l2405-v3-1-5c3d9dfe56dc@illinois.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223-kbug-l2405-v3-1-5c3d9dfe56dc@illinois.edu>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228183439.3158628-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3] efi: pstore: Skip variable names that do not fit the
 read buffer
From: Priyank Rathod <rathodpriyank@google.com>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Ard Biesheuvel <ardb@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Weidong,

Thanks for the v3 respin. Skipping -ENAMETOOLONG in efi_pstore_read()
looks clean now and keeps enumeration going through the end of the list.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
