Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294868;
	b=yMaTY2aC5jUhdgLpzMieKs9Qe3C/E/gTv8pIj8BiwLq7T0PIBjS8/jGef8raSvyHeNok
	 PRQHU/qtoS/9mW1ap0WECYuziUqtZE/pEmPIiYLuhl83aP0yreaUGbk0bG53p8naBVXDF
	 3+RUXxJPbKQVIXLCtccwrEnCMXKlrcB5u1oLb7PeBXdn/W4P6zjaG4zMf4ROlR6YDHEz4
	 ffb9UHqQ56Ju8WOWgukvEcp+01wnP2Mb8v7bX7wyza/0rVr+fILVyeTFc71CeS88dMNiP
	 HDiQVWks/qWKtTlNKYBBfsrI5oXkeGMXsebuc6qNiiYpsMxCJgLGTeN2sV07elVBBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RJ2SDGnOD1FNa5DXdDSIVE4iSceGLeSclly/ICVhWbY=;
	b=gjrel/Vx8tMtRdgM4kcKeUY+Vg4qYPRi9oKBlQAdBy6BKakv548BSYXm2gJ0HQC95AxY
	 7CWGN+1l388aB9Zcj5d5/RliKwykrsS9RIyl7p5dRkuER1gc5X9FNfhZfe+h5rSzGKTDb
	 QC8+lRfFp5+9SmDYrylAYqPMDKqv+A34JII9wbxHsw4tXCy/VQdbd9d4++jUx7WDvFSWf
	 YNbtgeN3eTP83e3UsdeGhsPh0Sc88xojH+bMKZRZPyamlYKyrw2L+vUIEv+kqVi1m6YCH
	 lxA3C0lhjAP9hrW4QlZFDLFN5aWuBpJ4YeZ3qnRrvF6XIno4YfSDSlyD8othvGXgUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=asJ2zTan;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D41606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D41606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=asJ2zTan
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso101689735e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796294866; x=1796899666; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJ2SDGnOD1FNa5DXdDSIVE4iSceGLeSclly/ICVhWbY=;
        b=asJ2zTans0wnlxy2GCSx8eocqaxmjd2TK3Sl+edfap34RY7W2iFBj2tFcvtR6Cwdcw
         4A/f5vJc84mdmZIfiQd7XHWuU59PxnZn293ktvht3rxRcSQ3GHWv4+3RO/7a1JbWzamM
         n2GGAE5oGBiUhU4djSwE/dbAz5DqwX4Ui4pqO/ZeGdE3FkkhS38c6x/VmUx+PbKbnnGN
         u8eLbm5Nv5k22hpOIqe74PHZKzBICQQLFxDrO5cHuV74SLQdbBxi1bTXWixvzYvnVMwC
         kbaGtOoZLM7Bny4wO6L5UHpQu9Ix+jj69tVOddAruYiOxyq3Uk/G6Jn/kK8MsPhPVeB1
         tCEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294866; x=1796899666;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJ2SDGnOD1FNa5DXdDSIVE4iSceGLeSclly/ICVhWbY=;
        b=c3RhiBOWnuXRKzEV+nKVOIJypLmpfUDnFORdJy82oNfdRyRe6pGb0UghpIozUjY3h+
         BdM+ce7KImi7YijpitM2CjOZbrOWTALKtggCfSSUj1Oc7HpJoByO23/ihYyfSLCgwP10
         eRpy5ncTh2Qreix3r2eR978QieZ4tl9nsnZExCjj+KZAxWsWMsQHHJVXWgNLhOZvclNr
         1d/sbC8rkNXgDJvE1ZgGZ+NRZbdoarOvUs02gxKXzMF3S3SxvxqGEkuOBynRh+4kPkd2
         P0hNqAUyOY9DbbJyxbStcW7/+8V+pIy8kq0nO9H/DDXe2lH0inJsAktgT6eIN9LYRvko
         Q7ig==
X-Forwarded-Encrypted: i=1; AL+hErGL3rjfiZqXxd/LR0IEMuKxTaT6F0JgVE/FVtVF/ZbAKxK193iD+hX92kgy92sr8fDp9Sf0qdGrLcRLIHk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8eKW+idwZ0kK5p5Q7b3OfEiqHYFBWNgbOatCwAwHukF3IkKOG4
	Ox/Tju2yPz70SYE5AlbykjkFV/OdErNJU9nB5x/FUFt6XSishVr3uYIahUJtt/gpwL3Xqf/jyl8
	Z6zpj/9LXgfskB5KAAQ==
X-Received: from wmim7.prod.google.com ([2002:a7b:cb87:0:b0:4a1:cf4b:72c2])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3b0e:b0:4a1:efba:511 with SMTP id 5b1f17b1804b1-4bb8882508emr895885155e9.35.1796294866102;
 Thu, 03 Dec 2026 02:47:46 -0800 (PST)
Date: Thu,  3 Dec 2026 10:47:44 +0000
In-Reply-To: <20261130231950.955224-4-dakr@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org> <20261130231950.955224-4-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203104744.2360120-1-aliceryhl@google.com>
Subject: Re: [PATCH v2 3/3] drm/tyr: use ScopeGuard for firmware loading cleanup
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Alice Ryhl <aliceryhl@google.com>, daniel.almeida@collabora.com, airlied@gmail.com, 
	simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, 
	boqun@kernel.org, bjorn3_gh@protonmail.com, a.hindborg@kernel.org, 
	tmgross@umich.edu, tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 01, 2026 at 12:19:37AM +0100, Danilo Krummrich wrote:
> Use ScopeGuard to call vm.kill() when firmware section loading fails.
> Dismiss it on success, replacing the nested closure and explicit error
> check.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
