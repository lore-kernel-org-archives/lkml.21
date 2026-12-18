Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601456;
	b=u+j9wmLAWv0+juQWvv8cua5llIJTNBdmpG59gtQe2c5byBOkSiwtH6TIl+GXja+ZaubA
	 jZ8Xfu/WjSH7faBVTxNf8swwr0W+JaXa3VZt+RKOY9l1JiaBih0oDKcoEPh3ZdCs18FGu
	 5vc0JjLsfdI/+jQ/UN3+tWHSvKbxkSki+AKxK7qQAgDr3DXhDtJiX5vxnwRe5lpYCzfYh
	 dgLNfUbVThJCyIcF3Ploc/mMXt2IfpTnv9JlevlXAGoGlrpn8L3UxsCk5xOELKqnRJ/VL
	 8eerhjen4rAEk3laxlSDV4Yu9WsGI89JoHC7FXKx6uQBKawsmFfmidKoCac6wrvFB8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SnYFXhYko4MaT+zbqLJMq3ZTm3XTI9zC7FKROh+Z7AQ=;
	b=QIRBu2snT0aN0rADLJ6BS4ii9CjeIXUYXQ5UWTVeXVP5QPGoe0LtNldtgh6EI7IO/gwb
	 TJZdfTtjgKt78gnS7qkZXXs4+JqLTxdV3dJLklFCZpLXMkZ31DS4W+BaTtEkNZeO49x56
	 0lLsZXTKrLLbEmkhx1deR/Eh76uz0U52bI/Bf3Te6os8pIgEIq8NAK96T9srrFrOWOg8B
	 GuTvuzRYrUYvGR/fY4OOkY0jbQUhXfibylUsY4s91K6GLt5gFLSAnQsG2J8U20DO0iuvb
	 P0zuzmypapqw/TzarbVXbynG/hDhXGGd0TwCw5b3rnUQ6JVjV82HwzB4o7V/T2+pkVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6oPoWZm;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE143606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE143606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6oPoWZm
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so361613a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601455; x=1798206255; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SnYFXhYko4MaT+zbqLJMq3ZTm3XTI9zC7FKROh+Z7AQ=;
        b=z6oPoWZmuEJQr8vvthhs3ib2aystbbg4XzLTtlctRaqv7n1bPjxoDx22BZioGQ5yZO
         P9fHeNZPGUjhR/HWYzcD0BFn+VGU/eQRZK0IYfPehPLnTzCAVKJkPNNqPhUdyop3Xk79
         fqbRRPewnU8JTkZmARGnXirhtIlr6E8bYaHHuxq+s4+GLprFHEFwSjBVYLpBCTxbt1QH
         oti+FwSNmr7WEhF4pf9m+Yf1msb3ImxVCoig0Ps3BgurxeUK4FiHFpt7/FEkuP96olhO
         2uU+JQM5/2JJItDrz2IZnz6/H8hpCTLo5w/4eOfnUtY7p9erY51h6uSeUOrudFONTz5R
         s4vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601455; x=1798206255;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnYFXhYko4MaT+zbqLJMq3ZTm3XTI9zC7FKROh+Z7AQ=;
        b=VL8MHSSxnrQ0pXax/AA+EFHLx9/POGHXglvX+bkgLDqwOt6G4wxmOQbnPWRDy7PZUO
         TZR5xl9n0jPAW7cpyVlTaSA595OkkQ5gWeutwM3ZHDZ1FcKyl71bm8CEROcjRYgto/o4
         +JN7OSu6E74zihZ72oM7NN+V7BqR+PjdD0s3AM7pguo8VJns5MpEouTcGmgLslXUFmdC
         TOQOthNQNU8IrP8R4I27okN6oUX2e0Iv7uUskRu7/M7uUM2XD6ZaP1FEAj0UmT2nhMAe
         zhYrxC06vt9sAPl9b4GJO0Nv14ZkGLzRCKUHEhPfulG66R6YuWVdx18supCyLNgjFu+7
         XQXg==
X-Forwarded-Encrypted: i=1; AL+hErGlQ3YU1UJ/DH0tGAukvrtuWxos/ehbtgva79dsBaxsJDrXOn7vAoQZYVID2KzVfQZS0wzmg8bJq5xk/98=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNydNBHFutn2tIZf/95o59RP4r8TtJbdangYOWqBsykCHeHGGT
	wXSxodL4SV8juQeO9QWQh/Cfg3uCISYrNuoYn9Qha9t1v2QIsvne86Xc
X-Gm-Gg: AZFdTZcdDJ0OBBhcMMCc7ijPQ9iVyFyLiZiE4ZBTWz6f++vhq1ArAyIti0UR5ez5iMM
	k8HdRzloGJIVGZku5eCz/h0I9vbP3CZ0blMQ4xcpeXf6JJTjkohyKQw6tCjSZvjcNzKKYK+fIyw
	s8AnjCpv4biImdIU18sh1nz7M6YZQwtsFRqy/lPISNFTiSincnyrc9VxTE04uc8M0UmLJIfzu7k
	D0l5PVC3PplZyvSRxkY8br2IuNq1jx+xNdJ7A5wc8Ey+dbH0Z8ohaeHILkT6PjwhrAaLzpKwVEs
	HFiHeKpSD7jtJLf77b10DwLRYhESM3dtR1KjfaN5T+HzWQGb7okX3MFcRGZjpGfLF7TbDFuMuHH
	KEC9ZrHB6JD0aywwwz4a8hjl5nlCu8+b7b1/MXGnax61byM0gyJc3DTD1QQTEVidFxdBMH57fh9
	beLohGabhbgXbEAft6EpJ7Gb475y8kKg8Sy6LgB1CHPCN3LVa1AnSPyyOkuZYbFgjOt2AiLHBfI
	1x6aK8h50GQZ0HC4XqeqgUZsGQq3CU0kBLjpvV9aXIQDTZveQ5ajhug8FxfBREiOhtme5gOIDtS
	I9AUh4wBC0b29cBYKzlk+O5bd/DJ7dkB0B8BfjubwE5FLfQshbWp0bBxIepNGUGqi04FRjeb/zs
	=
X-Received: by 2002:a17:90b:4f87:b0:3ac:3cdc:49c3 with SMTP id 98e67ed59e1d1-3b95e58d9c9mr4965083a91.21.1797601454655;
        Fri, 18 Dec 2026 05:44:14 -0800 (PST)
Received: from localhost.localdomain ([2406:da1e:b54:9800:fc97:524d:6edf:6a7c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d89dsm9595931a12.4.2026.12.18.05.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:44:14 -0800 (PST)
Date: Fri, 18 Dec 2026 21:44:03 +0800
From: Jianhua Lu <lujianhua000@gmail.com>
To: zeshimengxin71453@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Subject: Re: [PATCH v2] drm/panel: nt36523: round up Xiaomi Mi Pad 5 Pro 120
 Hz pixel clock
Message-ID: <ayU4o1bXlH56SOM-@localhost.localdomain>
References: <20261218-nt36523-elish-clock-v2-1-76fba4ca4a74@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-nt36523-elish-clock-v2-1-76fba4ca4a74@gmail.com>

On Fri, Dec 18, 2026 at 06:21:20PM +0800, Jialin Yang via B4 Relay wrote:
> From: Jialin Yang <zeshimengxin71453@gmail.com>
> 

Reviewed-by: Jianhua Lu <lujianhua000@gmail.com>
