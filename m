Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117547;
	b=B1DES9ijY22ADcc+cijXo3+uBSWLn8xyILg44JCL81y/fuRoaUjmv3evL6pxLaimGBfK
	 AnHBC8KIT2xsi6o2neX93uYnZVoMSbEWYS0m35sCU/qd+hEqHNcmskPlfGY+9enuoMXhO
	 GydgJ6PO9h8FWXfY0q16KYM74qbXqGSqNlHZnEqWFG2uw+OUAt6V6m7qihQeTL+ChKO8y
	 XEekcwAoEBFTD//CLW11LleTRWVqN4JYjsE5UP70Mxm2221k18Fl2W+FZcLvn/NVTnj5m
	 a1kbeo3MTBYvf3xwxYvnTH9AdzokbvZHS6cckSSObgbWDZclgsQvgmosi1U//Za5mDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117547;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
	b=sx8lhLEtoe4PvK4wxmHRkAUn5rflt6U4yoUUCytIGoUe7F9sC35BfFbrZxp9o2slIHH3
	 TdFhiSh7o+WsfR5dsvkUCXPAz3pHotbbqozPVI258P8/atH4pPPz7WQ3z+ulIXEoo2CD3
	 jmWK2EwGjhJBQNP1iNawXw48nBtcOPULXlDsPLFrEFjgFL3AIbLkjYdhKw9e6jsw6qRvk
	 FtQ9VkMvu2HiIGBtSDUYFw7BUt7uEb1kwHPIh+PCOVXOlEd37K49lgSX4f93VX+VFn6Wm
	 HNs0/fBNPYTyEBLfTgrLxMOETrmTD1qAhIEYA3ig+9QIM9R65Lnev5198/Fg2nsJ0Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3E5606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03f3631b2so57131575ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:32:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117546; x=1796722346;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vaIDxeIIZEnP1YHasC0yHQqge34xuK+W1Fhy9uUer5M=;
        b=tYu1ST95M0ohS8fEeEzQUcUn13u62Whs7Zc4CaABWTKVnwoQ0LegXPcfSxCogCOLPz
         lhGi3TYeuzOaQBkVRdodqPNyebWDqLcPk6SCkWP5PPj7cG6jiJGdpapQi3xHWmgjjHRu
         aIVQvlZDqszyVO43Th25ME/IzezhjBy407Xf1ogUvW+vK2zexZCTlEN1rE0nfrJElwxK
         P3WHVLYLJmSkBk/3FOssuWMq11qaL/yc+jkVZfkXNRdGOhc2ELIeHMaNPa1ST7YSCBuF
         KEZfcYvMgakMoVa4x4/joTRo1x+Gir+s4rkfNpFNI+RtR8YDFa01xPXu10+Am1bRBqPi
         MWWg==
X-Forwarded-Encrypted: i=1; AL+hErEl2hKpcRzLTeToeWqzUTahvnd9ulk5K8Z2xyQ6KzHCKJ+iQ8+n3Bo/JHTvZc2bO1rAvyMlsbOdhVYzM/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hXdCbhJ4jnycGe5cnsm2ysCvwLBcuJNpJG3umKEkcc1QlQkmg
	gufA6OeAwLNW3+bHOy2mwngJFhQyyh4HkBJa17TK1A6JPhj4eTmkitfo0Cbdar9h
X-Gm-Gg: AZFdTZfMtJRU5HgDLXiOTo0KxYEcf5CT7e7LHbeuTg0aBjJnHXkS+LgJ2rkJFt27Frt
	suK5hRLTmZMW6HEhVm5xbzaQVRz0fBM9FZNFavb4OHasv1hHEjowHKoLGy7yfsmc9GzK9LZLKE9
	DufEUllwQiGUJV8J0MW427mzMIniKLlGZW+j/wwwMVT3KD7R2WNeSGuFyxtDsy2FlcIiApHAmyn
	0qsGRJeqrrrTqqn4T6fyhCRyp5FiQPQ/9Qvoxj0H5HmCRRQvSa+enUFHWnwB+U3zsqZy6JXUqiT
	AkTW5VIfx9Av1sah5DGUnRC7xjNmJhCDT6AKYLJgs5UgdqcVQNSKSqc6b9X9ORlnXFKiUNVRvjf
	Xu7VFVloVpUVg+rPV5Mmocf2MaUacrx8cpsEbgbjlLIUaEeqbixPButtipKOXYS2lHL35cTw26x
	BS/PYCpVaVO90/dd2dlZi7Ey+qHwMEGNOjW6O/6J5WTIN+x7xWjDnVpXbRfSQf5Q2lEr09ta5Fk
	fyu5nmp1DxgveyjTrJM59OBwChCPCET6AdM3KpsRcAPc8eGFvmiAqkrlf6j9lly8Q4WUx35Hjn0
	vKq1v4k3HxQtQNo01cGD6Bt9kcaKIMJP+TfHvyDnsFmBRgcbR219UGK7e1xXMDqFynZQ0Elu1JB
	KIgKMua0wNAi3y/3qAzXe22ExmxM930L2E3GM0iA=
X-Received: by 2002:a17:903:32c7:b0:2f1:5992:73ee with SMTP id d9443c01a7336-2f1599275a6mr35942885ad.52.1796117546158;
        Tue, 01 Dec 2026 01:32:26 -0800 (PST)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com. [74.125.82.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm172012505ad.46.2026.12.01.01.32.25
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:32:25 -0800 (PST)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so17566515c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:32:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGdGW9tPN2H9rUwSmdAFzXUWtgCSuzSzn7+Hnpn3qDC/eiJhtiB1pY85oDHVB3kfviEIgpGqPL2mm1qOKY=@vger.kernel.org
X-Received: by 2002:a05:693c:87da:10b0:386:aaac:7017 with SMTP id
 5a478bee46e88-386aaac73a6mr27483592eec.26.1796117545078; Tue, 01 Dec 2026
 01:32:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-3-21e6f1c816a0@telaak.dev> <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
In-Reply-To: <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 04:32:14 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
X-Gm-Features: Aa3M54pm3-FnhQiyvyzO8ljGZ-hV6cavung4sYKUwmk-ESmglFh9Opu0t17ZJSY
Message-ID: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
Subject: Re: [PATCH iwl-next 3/4] e1000: attach a CE4100 PHY through phylink
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Russell King <linux@armlinux.org.uk>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Maxime,

On 12/1/26, Maxime Chevallier wrote:
> Nothing mandates that the PHY you've attached to the MAC is driven by the
> MAC's mdio bus. If you have an "mdio" node, register the bus and that's it
> no ?

Right, the PHY can be on any bus. The one limit I would keep is
registering it only with a fixed-link or phy-handle. Without either,
e1000 still drives the MDIO registers itself, and the bus would have a
second user. Does that sound right to you?

Thanks,
Joseph
