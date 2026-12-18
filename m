Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618492;
	b=JUcRIyRR1Q5hGu3TUP9P3WtdKeyRX83HtlRvTCWY6LRVf8mBjjd3LBvOm2nZJD9Xn6X0
	 XfLmw/CwPWRQg5ycxZmGkGobvrWly5soNHO3b5jnGMc8+tqVmmkK0rJ2kQouswVYegEYQ
	 g8YXez7zbSqk22cK7rgmW3P1m57W+sGjEvCL08ptJSjv1M6UfAr3Ez7g/Ss3iOEpYCMnI
	 JVTP3LOxKuVVOd1NweilLP5StHS3n3ZzXedDgsUvicBgCulvRV/ZiC40gHxaeHpQwkT52
	 nfUqs0e9UZJDiM9PS0Dndq4sUghBcP8ZWhw++7IuBbwxlCQ+IjGeiZcksRB03E/b7nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tlSfDsOs8RnXfwmxrWq2pgXPs/1ydBYxjXzkzSjrsDQ=;
	b=0McDHuUcOqiZHzNg4qbKGEG87kdnRk8ZSBh0xvPNb73ITfrs6uF5soLrvARLOsLu8/fr
	 +kz5vxKJs2mU1CMO8ADOAHyRfaL1YuA8xTl19VGNHF4JUZsS0QSXe35kuaInWmHK+tDB/
	 0w1SgPL1SUd7ZM54PCBYamWpVHisx+ML+2BF+/YVBo7Y12tRQXcsrmZNVZKBRu8eZacEV
	 MEHGOQPaPOIcnY+EWJ05fY6eoZ83wiEW6bf6iVbKCUzg3UR5i3Ue3T8FdOiFnl8NXAgtm
	 BjfZffq9yQd7oGG0H29MIX7rkUeIVJSXhHVvs7twjMXkorQACn+h/E/mEo+gRkMHN4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mpFE3rjV;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F6C606A687
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F6C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mpFE3rjV
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57e3f40cc16so1697916b6e.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618492; x=1798223292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tlSfDsOs8RnXfwmxrWq2pgXPs/1ydBYxjXzkzSjrsDQ=;
        b=mpFE3rjV/Fr/BgTyY4Rzzx56rXlqYW6GIoPxu69cXn5kfKlugfcOQrI+CXNTghYSQP
         OFRPDU+fbCA828ORKS58rzy613gohlJGv5PEf723pZNh+gmVnefK6OEYZ70yEItLEVFc
         mY+qk3aRnJsbyQFfzpEMpvasq+xDvuCV+4JXhFziFGA0CpQHI6X+XkjAMwp83K0d522U
         wUieRwx/XCyZ6uJ78OyRBSNGYMUwUFsJQglasj90LyVtrs0Lbxu8Hs6E+kI0GO7RGmPR
         nsWNU5bxABxYtpeC4OZ9BrLCpxAfoe7xyPCaFjKctdgQGq31o3JlTbd2x7gp0RGuPDQt
         YaiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618492; x=1798223292;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tlSfDsOs8RnXfwmxrWq2pgXPs/1ydBYxjXzkzSjrsDQ=;
        b=YxLli2wPb8kwgCWVUWHSBxXPxNRcf5yQSFwxKTEFlXgEDTa2TR3SnEfWSSSiOwRgHD
         TdKvRQFRnOQzV7wRpxA8d7lBPJydpr/SbIQJ9LoxPmkh1+xR9kCvVIFGtHFsyVSs5BaB
         yeuHymk+BMZPmzl4e6W4FNoKaEMvtytKc/hhAqJuyvx0TTHRu8HfGSqjkboZyt/5PU3v
         EhGStBXFA/8MVp3ag+arBvWb87jCPq/jfJ5odJX+NNyuuafkYUpDa0fwn0jjLDeTJQDJ
         TiPIBpf/sKr/iAPJyPx0kQya6l76PflAmPD/3H6ZnwnpoKKKqYtoNlC8COTT6X39NAZQ
         kbiw==
X-Forwarded-Encrypted: i=1; AL+hErG+KS202UjWASNMJbb4AICOitsDr1f0FAynaV6GPhcgYqemjLQJ6Fo9aPCTD1ARlxEHoTYPyV7b0PjuzX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBLi2ODPcVJmt1OhEVG8r994a3kynCO21RnU96i+NjlzlCOXfR
	WEvBc+qIjuCMU/OkVSyU91jF2fgdlTqIbtv76tQt5Qgw5Xy26d81p8j8wdzFgglcpJnnFdPmLtx
	bjkFvaTpa48kIMdE0fErBJMvdh6dfxPzBBw==
X-Received: from iozh4.prod.google.com ([2002:a05:6602:8c4:b0:9eb:46b0:56f])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3d8:b0:4f9:6348:cd3b with SMTP id 5614622812f47-582733da557mr5427692b6e.41.1797618491443;
 Fri, 18 Dec 2026 10:28:11 -0800 (PST)
Date: Fri, 18 Dec 2026 18:28:09 +0000
In-Reply-To: <20261208000205.1191421-1-dcemin@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208000205.1191421-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182809.2255707-1-rathodpriyank@google.com>
Subject: Re: [PATCH] ACPI: TAD: Check for a missing _GRT return object
From: Priyank Rathod <rathodpriyank@google.com>
To: David Cemin <dcemin@nvidia.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey David,

The fix itself looks right to me, just one nit on the Fixes tag:
commit 95c513ec84f7 ("ACPI: Add Time and Alarm Device (TAD) driver")
didn't include _GRT yet =E2=80=94 acpi_tad_evaluate_grt() was introduced in
commit 3230b2b3c1ab ("ACPI: TAD: Add low-level support for real time
capability").

Thanks,
Priyank
