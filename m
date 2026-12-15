Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352629;
	b=gF4u+/3NmQzJ5JOV8dk0tMmiwTdlGgG/Lk/SFc2ix/NgK9kcfC+Rvr27gQfhwvKHhK0Y
	 bG5ihZHzmLSWYWTfOy63tjDfAwEseb+rzhTJziEfEi702MOuuBby3UnkfM4id6MOnL0/5
	 SlFh/hSCRKhEQZoiYKyiCWKVAPBQ6M0tEW0gz8P26NhIbthC/de9FFVvQ7pUeYJ/8E4D3
	 VgHXtiKzMWgF9rrwZPd/lf6tsw9JZwhWhgtvtNdrHeYUGYD9lcEHEc5n6rN69xQcCwtcm
	 TMh2B8yU3olMprZRI1BlbolKHIBMSiXeQQ0+3Cb87XfLSEVSat4BI62KtP1318iXpSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
	b=gzQ5lrNmapthzqij8JnCOuIlXN/NvryO4FwVbLeBcm6Sya1QgW8vLXj1yGv52q3UWEWi
	 SBaFyJXwUMaOjsqb4Yaspn/DpdXiCMn9PEix+kdl5ivAnTEGmDem0W8F0Sf843ifUA0kT
	 kX9ZwcA5tnQQxgNsPjFw1f0cRUcNty4nAfaaG24brGBBNgahWlWFvlLH2wuWeTWQ5e60S
	 wwp6UwlRr6d7y9zz/eXrgbIWCiYrXOYY5LQD5g+gex9BXIh+8BS4+8RWh88aK52pVEjCB
	 1hvnQCY9auOpXIkGZ4gf74bjD3T56RdKBtHibT9KkkAdtZGtfP/z0fGel0Un5lUVHHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nadox.se;
	spf=pass smtp.mailfrom=nadox.se;
	dkim=pass header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=RuJ3X4Sq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9853F606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9853F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nadox.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nadox.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=RuJ3X4Sq
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5273da69b9so168165366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:37:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797352627; cv=none;
        d=google.com; s=arc-20260327;
        b=IxkCuGpud/c7WOOOE2VfnGhLwEoMVD+zwxZsIEz2gDDYCDqtEnoEslrL/hGg20gfwe
         C6/oTLI1DQXR+3Rytr6GGBAyVBe8VSHtoIH7J1Gbcv8ja8bNR+6SiV4C2+MOlkRpqwtj
         W3DgHmDQ3WM9cS+5QaKFls2QiVpsXL+oK4+XgeWlak+lEmBodaPXuC+8IU9MXzjQdgGC
         s/6C/XTvek8hD2mzqxA7q2thWnhZzpwFMepybBW7GOSzltvE9/FQCcp8VwlgbczoUyQc
         pSXOuOlPYQx9mRlgVVgBia2qAUGcbqcHj3VBB/D6uhHm/JQhTf1dOvdkgurc8p1YoTQJ
         zQ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
        fh=0YErHNPhHQIAJZTUNIqHZpGjDKDp9lyrvyyeUGpt5Sk=;
        b=qBF6Qk951xU89w2bdHa1XDiH61uCAvJDxM2FXxi6fhldVs1Zvo8p5QbZ9+Kd26AlUs
         2eqviUV78tjxY+r1SCftz5I6/KGOAYgO8rUe7YUIIZdawCVtSihvep4vfVSUU9DQFj04
         /ssfX7g7QUuIXwRJFLKxgUN7KxmF9que9f1EfjcaIJxNatm+d+5syZC2BhMosuQjXSov
         yQxY1W7/xgSdHe1nXoibpDHLOH7a5YIR+oslQHVEdGJmRnnaHDxLrLWzm94SyvQjIzkp
         tQqhqa/Ob04Oodi6zGkuU0zwxn0/jemjJdVY5qyij4QZv9W7ujZQXERvC4FqvU5l+LfG
         CR4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nadox.se; s=google; t=1797352627; x=1797957427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
        b=RuJ3X4Sq5gdGZ9hgX63HEbGMAybzDUNscOWH+tF6rAh3WgqDol2AJeUH2jLfvXb7yQ
         zNLNEHHqzSrmt4j6lTKFDSQWycQJEJ340GZedvdwpQUtZ6VUJaOc5aNe4u63A4ailrtF
         ipLrnfpwTXusiUrdlHqUVhvWAo04RPR3Ivn3ftghu2fPygx9VXVHAw+Xmr7uFtubbJUF
         JwaL3fqkUb9SeWTZK09GKIeliQW3dNqY6Eew3i8tc4rnyKuLZce4YBq4jYVRAILu2okS
         QOwWpwAj37puxz225sXiO0eWAJ/16jfYpncOLiIfZ7mzvJZkTgEM8IIdCXoq0ELrERk7
         Oa1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352627; x=1797957427;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Awx0TdpZTeN0MPdJoPeUXvJMHm1/Iq6gSi6jrCbhj+I=;
        b=BKb1NszNjwv2X4k4uzxQlXvEzd50030rXHuj/SatulyWqgXzn9HXAtKlXkPtvmsqdV
         q5v3GxIjmFvpmkwL/1TeZI9wScVLU8frZPoCAWE/+jIo9E10tXs5spWnZlaHi4bpJq2e
         Pe0FtuPOc+JrTqBHTVb6l9GHp5Imc/YlC0j+kNtM0icQW4HJFwNCDAz+uvJKGYg/z+SA
         g+GsmlTjFM/m+03FAUODuRrad5EF1QHBTtm1CWEWfkacUcwIo39iK+7W4DKI8roYA+ip
         A1q4PiiUuFNEfQexJPbQjket6Gezo0Sd2DlCoicwSWHjNRC8BfSnA1/wa1HXzYEbw+Ac
         EHCg==
X-Forwarded-Encrypted: i=1; AL+hErH9k/SFVhkuMhxWRAMX3cAaEfxVelm0QOMzb7NAq6b2DGo81kahe1TmZAweEH2rtKUIPZBJfx71Q6DZnGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HM9jeA6i6Av7XoIksEK26Ida3+aLjqmylHVXt5T2smVVba6Su
	Em/tHcIy3l8z6EFWuV0kHzE4eUUk7TelOrk7OBM4h1kpwMKEcIQwPZFQa3Wl7Z6QKuWqg9lVwmJ
	4PgRxq9Lr7/P0QSz+ZFxgywJrFwBSRN2k+N7YSijC
X-Gm-Gg: AZFdTZcTcMWv45JBYOis4ic6dL7Bb+DC918RgUR5zb9mP47kU7hqXfddcMI1e2TJS/+
	eTMluLazT5pyIVY+9EZL2d1Iyd/xWyPx/WBEVTpzLLYTOk3nbEDjD/LWRlSSuBVjIP1mEq67/r3
	JcIZJRbG/bNCvkesM1BwBGsqftSpPrd4BAr2o2SBe0SCSKZ9hSh1M4LDDsbhY0IkMYYvBUk+bNG
	29h6RwDEiqAzf5jKnl0mS0UIkIoSWrTjbInTvIGurhict+DfxPYEkQ1V8n3FC14iwPPjrGBs0Ns
	lJdl4bBQJ6F2AA42wopiOyZKIUcR9S7DZtmzVbWYdHQjbk/Gp0p9yGb+ydwvXgj6QkdD6TYjERn
	miIRQpyQYWybo7nAwSbX82VMhdx+wA4Oe+7kU0fGWi61g9mqx8LYbMGpTNzYqDXEEuNyBdjTto6
	is4uHwNK4lMBEM0tbgTCIyOZU+VdW7LNL8pqYAiSr5uPZ8sWbVC0O//m4=
X-Received: by 2002:a17:906:4fd2:b0:c55:90dd:4ab2 with SMTP id
 a640c23a62f3a-c566e261253mr15414266b.3.1797352626738; Tue, 15 Dec 2026
 08:37:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se> <ayFkUqImPsDgcfkU@intel.com>
In-Reply-To: <ayFkUqImPsDgcfkU@intel.com>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Tue, 15 Dec 2026 17:36:54 +0100
X-Gm-Features: Aa3M54qAEJJMxjfPPkVaNhv0DlhhK70aJtldoGgPjzYwOuHSRG8neO82bB-BNvc
Message-ID: <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
To: ville.syrjala@linux.intel.com
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com, 
	joonas.lahtinen@linux.intel.com, tursulin@ursulin.net, airlied@gmail.com, 
	simona@ffwll.ch, intel-gfx@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 06:01:22PM +0200, Ville Syrj=C3=A4l=C3=A4 wrote:
> We're not going to add these kind of fastset hacks back. They are
> basically unmaintainable. The correct solution would be to actually
> implement proper SSC support.

Hi Ville,

Thanks for looking at it. Understood, no more fastset special cases.

I'd like to add proper SSC support for eDP on the SKL DPLLs instead:
set DPLL_CTRL1_SSC, account for the downspread in the M/N values, and
set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL. Then the state that i915
computes is the same as what the GOP programs.

Which signal should decide when to enable it? On this laptop the GOP
enables SSC, but the VBT has lvds_use_ssc 0, so intel_panel_use_ssc()
(what intel_cx0pll_update_ssc() checks) is false. The panel sets
DP_MAX_DOWNSPREAD_0_5. The VBT general features block also has
dp_ssc_enable, which i915 doesn't read today. Should it be that bit,
the DPCD bit, or both?

Thanks,
Andr=C3=A9
