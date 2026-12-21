Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896745;
	b=UwR7F1F+tn56aqlE9NRUFU34ndl4pqV+paWM4Tfb9nNK8A4RrdiuZz37DP/EItqbJamY
	 /0pYqn1s8tpoky2g4XmsHLFVFo+EpzzqM3D4tVib3FiQoc0/iwNEmrVhipuBrfdwJq0Ov
	 Vwbi6kBhqH5wfo6qN63NKqe9fZ5HOfRKRKIGZkTHmbDsZ+PiotwuBkC3adRsttqWFRONg
	 snT2Mmi9lb0rzuQv6Gj5rjuMvmr3Z45KhBIBF+8fAJ+UqOAJEvGj4b5LNn39hnSmYqFWl
	 YAzJ45RA/n6k7906lThgkXEWItiXQFM2qX/RERycpn/DDAh/ZjTO+XbC5XlvrsvMF7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jXrz1A7yqQ1AevBOgjfRgBM4OX7VCbmJpzsd5ij0hUI=;
	b=0iKZuoFqz+SaKpLDAFRHpAOlaXKEekjAHQvOuHxYYB31HkbUXrGV6jsN/pqPXs0ZRRYn
	 hMho54ugxiUo7ElB8ZnG8Z7/fATJdaFDeJkZU+c8j1o/hUfl5Po4Q7k0gTmL7jp9gXe5d
	 dc5AmbgcRinKMw5exP2t7HEulgz0IEWRF1hhcmTYxZdZ7+cq+qMDc5kT209cj5aTN5fb6
	 RUDhGgMp2uxbUNO6bTFMgs3vgbwDBGrFp0rqtKOs6S09fcu5WlRTb0xqIwkDMPgsP6FbA
	 sz08KBsxsbmWPBbqBzMgx2jCL/BwGehGPcIr6zYRUzqNhLorNJ6ULrMNWa867KmdDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymXM4TIl;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF406606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF406606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymXM4TIl
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71d96a19c28so128776eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896743; x=1798501543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jXrz1A7yqQ1AevBOgjfRgBM4OX7VCbmJpzsd5ij0hUI=;
        b=ymXM4TIlVboNz4oHTXrlSJJ2sjT1PgarqUFgJN70XF16f/gXpXPtctiRE00wCDOxlh
         /GN5H+ESca6xILmeHiA48NvrhdJaxujepzRdIYGuM2JPevj7savDlqtzFlWnR9w6mJgV
         Z1mPXPRzkvYAjT0tG4k+6E0otAmMh1BPKjScghV8RG3XIoW5+HGbpDlfzZvN/96vBsqK
         GEZrzAasyMi8HFM+jE5fSus3TzHRXP+WrCbuhdfQGxEEUUbuBF3/U3nuGSEx5eaaOfj8
         XKhOJul5Pc0W4cZAjJuUwDDtA2o0gbdx0kQzSvWx2LvZKNBXJPcWyExkTB3AJ5GwB/UC
         maQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896743; x=1798501543;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jXrz1A7yqQ1AevBOgjfRgBM4OX7VCbmJpzsd5ij0hUI=;
        b=D76pxovKMjfwWaxOti8HlCjO2GbkXo/+FnN24lBYdfo/6gnDKaqQJTT2c8tZopCVDA
         6LN2lm0czw/ssH406JE8FU8EJ/KGjAc8pgM7LhmpOErANn+QofrBkRLu9jMD6gfPGqft
         xVvUSi5cOaUyhBz56D/b7oDvZrEl6ZkRkw+axupen5pO9zwKZJIsMXbrBSK4kJQdBp9I
         5huoXPhRlcDk08Eq1/QAm2IbPKQk1hH7+vs61v8yOlHbNR/px9N6h+2ohYPYgY5k1AlV
         MSqpImKUY3xOzhUDWYKZLkbomIGIRYo15KTJ5bYH4QgTJ2n84V4hzZM6O1cNLGknl8yf
         dwvw==
X-Forwarded-Encrypted: i=1; AL+hErFneDX4UoHYDs6jC9q+vjATpDmkozedhX8n2KrDDPQELlK6xfSiy8Dqt5RUIwfoAUp3S+wvEfKm2re33Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxurWNtbvADdFZtMjS+YWYz29NzTkhOqK/f6BJxMu//RRXiiHn
	oveqHhkNiqJch8bfb7+a5qVkHfT6Kzh0oSiPSm6GGqn2KCUN0Mowbf9g
X-Gm-Gg: AZFdTZdccL9muCaguj26WFwRtKBykCVtu6GF04iftQAdHd9TV/C8Bf5qEgKC+2RuisK
	aF4uZp3JIUut0rgHC86vx9T8s1iNzU2I6kiDfqA34uvuJL+oziSqwkrZ599Xi14BvYfjfugx46o
	x2dh/A3jE049MYicTtRKsB7l/Hk/A1j389UOvCPlmj6r/GWFwTomuUfXcE2ismQ/LNMQtBSyU4D
	8Gxc+fQZWZ09IYT/TPD+Ywcj2WTeK6cMWBZpVSDsgajJEbwO7Lyz6QDeBC2zhFJG2cCH5mptM9s
	tI+FPqXeH57h9Cm1/AJWZoJeB2B0orZOkjNlCqHTwcKYpYFMXgi0aVe0NisFhzty6Kl8OqiCYNE
	u3X3bUj4vxT/93z+oZFKo3tqcRW5u5cIRzkWKwXcrkH3MK0HMyJMSv+GsnZozAHts/nsbCNRmhj
	c3ZTVH5HgYS9jicXmDGSmysjelzbVVnYXoFJdEAT9ba6RsX7pz70o/jVBeu+0cSd+Ou64wYoXBH
	cpt86lBG7owPV+0Nnjf/iPhpGv9jiAREisU5MdhA1CRUTRmz4mEJkKZ9k/KhRGsZFTY6UrIxEbg
	ekR9HJ9mBWo9HmOmVLeOOnEdsEmyu1AcMxQhx/RhX8Zv+cDZtTlB2Osy2C5bst0qQzP7RkIlmd2
	yFAYL1y35cANTkzxSrcuAWA7uROxiiHY7sYPOWjU=
X-Received: by 2002:a05:6820:4b86:b0:71b:8696:f9ac with SMTP id 006d021491bc7-73abd13cac9mr296406eaf.1.1797896743604;
        Mon, 21 Dec 2026 15:45:43 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm3974482eaf.8.2026.12.21.15.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:43 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Ratheesh Kannoth <rkannoth@marvell.com>
Cc: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Naveen Mamindlapalli <naveenm@marvell.com>,
	Hariprasad Kelam <hkelam@marvell.com>,
	Tomasz Duszynski <tduszynski@marvell.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-pf: Fix unlock of unheld mbox lock in VF VLAN setting
Date: Mon, 21 Dec 2026 23:45:33 +0000
Message-ID: <20261221234533.1011836-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayiwSFBz30UUugve@rkannoth-OptiPlex-7090>
References: <20261220170006.3834318-1-bailuyao1997@gmail.com> <ayiwSFBz30UUugve@rkannoth-OptiPlex-7090>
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

On Mon, Dec 21, 2026 at 10:21:20AM +0530, Ratheesh Kannoth wrote:
> >  	if (!vlan && !config->vlan)
> > -		goto out;
> > +		return 0;
> Isn't an error case ?
> i agree, this is not introduced by this patch. May be we can address
> that in followup patch.

I think 0 is the right result here. vlan 0 is the request to remove the
VF's VLAN, and in this branch config->vlan is 0, i.e. the PF has no
VLAN configured for the VF, so there is nothing to do. "ip link set
<pf> vf <n> vlan 0" on a VF without a VLAN then succeeds, as it does
with other drivers: i40e, for example, treats it as a duplicate request
("duplicate request, so just return success"), and ice returns 0 for it
as well.

The patch does not change the result of this branch: err was 0 at the
old "goto out", so the function already returned 0 there.

> Acked-by: Ratheesh Kannoth <rkannoth@marvell.com>

Thanks for the review.

Luyao
