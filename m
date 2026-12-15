Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332590;
	b=GBgb8ruxI0AmM3OdPEtkwoXgSJwz7WAj5NvP3lkZHkQnhrDN3lMdIcJCFlANxG9QAkpr
	 Tx3UrXyEBqqWZLo7j4ZuJqYB1WaSZo7giY8raloXIPgI4dMTai6XMD+SmqF64f3yEtsLU
	 m7MBvLG9d08gA8H7U7wAxVnQj8/OomX9S27AEjT0Yk9kh+UCrmEQZwwk/KVmF1aVZhpVY
	 ptrEueH8XB/yvwvwuEvgNPG/ugqfS90yj8gCN/e/2BOQ8kWA0uVHbJOl1nH5/fwRvI7/7
	 HgvIvnkZ7iaCXUMk8qjOmwyrP58wiRR3LemFJWVDjM4GwJHbOGQCO7/RyaeCRIipe0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
	b=UCeEOKax/i+VRRpWsaksknMnKadPr5x6qeRazMXi6zqB8sTNgl9Srp1T5QVFqX7GjWg0
	 zwjTxhGP7TM0xy9YOgaals1cWMdTwKIz9hvADOb506ZTURbvesYKi40xZr1c4A0Lq5vCI
	 jD41nmHP0dsKHN4BxFHn208xyjZhN/Ru4UD3ANS0nes80ZwjD4VrTO+R+hxofgi+Of00x
	 0NwIpjKHCR+LwI2bkEvHAlViRbiBq1o77gMqlSZ6rVMX45iYS5SaWYEcmbDt6rz7fuVq5
	 wllppvN1ORd3sPf4239rH+61ptfQ4Pwp+KKiaRP+FAAREqT9bTWIvZ7iAVgS7fUpiZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOKU0wIF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F29606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F29606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOKU0wIF
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so41175e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:03:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332588; cv=none;
        d=google.com; s=arc-20260327;
        b=rvZ+OsCByCTAURk/bq/YF0dbz2PgTNBJPF9KgRiPFXZlYLO1v1aWg+uwXuRbDjU41l
         ad1m0M8waD1FVK5hq0lsBP32oTzdFqFAfWfxNQQjDgHetQ8TTUmV0rn+er47TRlWlk7i
         IEfIakXzKbIRRtMri4woY6Z18jXusxPyxZBuO6y5wV//8uZWjl2ZXsg3gnSuiWsJkTHv
         KMFS1d8WhM8GvwoGuXvAs61IyRdvBEhcyNBmOMI+zYhmxZ299807Mym2btIjMGwKauWN
         H6bVZ5NVp0RBU38WFEw8cRTWxQ1LdPaNrMsApkKqXdh48zOri4m+6kf3P74O7rStLqWy
         1qXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        fh=k5R73sS0HqkdD6WROxxmvQXzkZwtrV4DHy0uEECPPZE=;
        b=Ij8qt6IxFQyF4chRf4U7b0uhD9qx3yo7h+OtKc4C1gNT9UAWrgaiTz/qbjcYxmZx+T
         jDNN1S0P2PAKfFKGyREd4DavbMMPNzX+w4eI+W/YxMGCOSgiWhlwwFa7YSvH8C6hmBcg
         KxJwDmClrPHht0yoB+M6eRoSYBVCIh0xoGBNryjTBHNbHsuK0BuKzoZMUamb6qYgZbLJ
         iU8JOm/njfiUsJw/bUW8yRS6rNzElllihgM+u7mNVJtMw5p0hwyS7n5ITlKMFS/+8MH7
         RWALqJaaJ6Ab08yjYf5FDNZ5gN8NXiV0vRJz4A3YQvtwqN2bEwqqyhcRY68SCVBD9qHh
         Xhmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332588; x=1797937388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        b=hOKU0wIFX1faNeaL9+yQJgPYnl00blM/cxm7W7qrRoXGkgXOBWpza+aYVbufaG/NZ0
         jJQ+aFVbgNCm/yw2VmHGOugzLA2nFqYLYhAsfDcYSD5Ie9G20Yti5Mb0JUb2UEWbTH5X
         nOFMoc49URzeXd9xm+vtxuZNYhkNlZK27Lj4QvqXAa77yUL7YlRKqRiuOx+BNPtHw3TE
         0G/Z+O3zo/kmGD2+5Ej8Tzt77OR+e3aL+q0fy/dvC+73hWaHQjTGWfQSFm1nab7SHYeI
         zYK50rwZdznWQ0yHLAa/QX6S/SIcAIW06qemJ4PSO8+kMXM++4leT/A3KlZclmr75xK0
         TMrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332588; x=1797937388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJyWDGNYdo7cgULd+I1Yh/74h+GmRmW1ywJZmFliQO8=;
        b=ToIO2UwobPKYc9Ge4WvcLjw02eziB5kxOaYr6dR2gYwJn1vQqsA2Pk8oUiIJ8hBvKZ
         HWCWYhh8RK1zUEEL4tkJESX/6otYC4bui3ppsWQrOdgatW68IaqPaWDZmRMWbYM1pRuO
         oJsg+O+LKJMDre+z7aPYSdpoPLNIVVnUb+4bxuvS0ARHVEjdgxav/AS1B4rjRgAYJGXI
         dtWEheMHOSwD6Kes25oXg+Gficd7V6vx4QgxA89Mq4f7T9cwCqUZMqas5hPYpmbpftrX
         AM628buKZnsz+msVAc9lKkTfVFecXirQNWHRcCsR7UlrT0omIhoINt1lPd1PejmJT1xX
         Msrw==
X-Forwarded-Encrypted: i=1; AL+hErGZ5qzhY8yoUhE+QVJXlXaMTA0iHsw5MGKmEKF/zqIxOOcrgs4Bwqw2fWGRWF8U78w2KsiFX9EdXSD5ZV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGliyb2afyHaLn5oIMr+ukz/56S1T7qdBrDIJit5bY7ch3MRVrD
	29irZx7EgQupcyzcCe+rWpZ1qBPTvlu8KqKIX9ZwMZXol5zd2OuPhj82XO/SnxJt77ySr41ooco
	q05Aiy5W9JLQwvtS+2ernUTcIAYQjy3A=
X-Gm-Gg: AZFdTZceaTGLZ1TDkaz0QCUen+kICdfiUzidnc7aKmupploQJkiZDpkwQ403k48Y/Dz
	+xBM27Rpihpf6ZQ0s3e52RHUhvOJnt8Hc6Ayj6qEwMP54NnVPu2NGeFtyW/Ay1vHoSsrTy3V7tb
	Xq7Y3TEpVL57kx5mY9VSODruhK5qDOsZbYD/1MKjBIjq8sc0OB8SjIpDKW7AhWUUzg9tLB3Zi3S
	3gHrG2iMr0x56uWtGNvN57yN/tyMy/nUTA/oHs3fmIpxRn/jq333soqe2q9vZcehPTejh7HGAPw
	pLUYlcG3JisZIWJZVi4XGY5VNCoAwNnZiKoVojjfjgV8ftOughOzeLMa7ylXDETxX8dXpUMOSyK
	0cCJ4CmXrPiQ9omrqww6KFh5gIgS9ZdzmgMUcDhWRVM8rDerylOmv8C1zBWri8yI3L3c3dstN/u
	xaqXbqXqT2fI06jIUTQTd5gB5d1QEeI2a15zP9i1MA3CcbkD7GeJwmxDrgN2OeSN92MTdHUEoya
	77hAf4IvHJxfElzdLjCKJTqJr2tQBUJGFKymzdemPHl6OrCJUng/51zV6Y815em2p/IMDzN
X-Received: by 2002:a05:6512:33cf:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c53f0681c7mr741004e87.2.1797332587407; Tue, 15 Dec 2026
 03:03:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org>
In-Reply-To: <20261112185748.8877-1-da.gomez@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 12:02:54 +0100
X-Gm-Features: Aa3M54p91cuFJCKdRicSGXRWBPhGbXfTxItnC5SQpKqQBEHjSbjvitupSgvIOcw
Message-ID: <CANiq72=ZEva_UN6-1Yoi50i-g4=Db2Tfdwj3d3zWoTqHbH-v5w@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Daniel Gomez <da.gomez@kernel.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 7:58=E2=80=AFPM Daniel Gomez <da.gomez@kernel.org> =
wrote:
>
> Hi Matthew,
>
> As mentioned in [1], this replaces the earlier v7.4 PULL, which missed
> the merge window. This PR is rebased onto v7.4-rc2 (no changes), for the
> next merge window (v7.5). It has been in linux-next since next-20261102.
>
> Could you let me know by v7.4-rc5 whether you can pick it up?
>
> [1] https://lore.kernel.org/all/20261030101626.0-da.gomez@kernel.org/
>
> Thanks
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux.git tags/r=
xarray-v7.5
>
> for you to fetch changes up to 29f1617aa1dbd0803736403cd63c4965873fa621:
>
>   rust: rxarray: add rust xarray support (2026-11-12 10:14:36 +0100)

Merged into `rust-next` -- thanks!

Cheers,
Miguel
