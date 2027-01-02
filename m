Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878775;
	b=FArxyRQf/Iae/uSPlGN0GlH1pDZllZSjG7dmVp/5Hbc8A+x4UEGROXd7dVZNvuuYyMWz
	 SmuQFJbfzG7ic60F3e13P2cnPcyQx7w4FtSerEqrflUbF3mmvglbK0NOhP96XmutfEkFF
	 WT/qO5cWyz+ohzzzclH8stzSNwdF2+YpBmlGrgeDdEJntJ6211mumnYJtDm2EqkS7d9NJ
	 qo3fQU7LsLKT3LeUdW3/yp8Nxiz9osQtkSlMs3WN9QEJLvZDc2bsDcOI/o3IqUTeORrbG
	 ya1IE3n8xjMj2vvsvpENumgk9Uf+Orejt4rP76P/iTh5q9o1XOQ53lBWfduKFV1yiQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878775;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=4QhgnJtCXdjiOrDFc0+HtAGAb3/z47DuqunGcBaw4oA=;
	b=0l2w+e5ljExlKNIqrZBWeBXpG9nA1+yXwWPLRV62i2pYRonXjJtZDycJHReXxZqke9QB
	 hFZcVebFucJ9F1fGQUF+rwUyNo2Ax6l+N1mBt2Oy5tOvo4bzmyDqdhLyD9xuWzYPFO4sK
	 f9C00YYILMnPmy4b865HqrcEZXtKkqtgbPMyGIBIrBubcM7SHNQGhtsIhsFXInxR6gW5j
	 HDXS/29ka/n7Eig7pXXYLxWvpKufPNxjmvDUA6h+jtTpBmYmM4BL0UPnDbRxmkTNPgABR
	 pftMt7zMcn5w5O1LtceGAHC8aC1dCUhcHOJKIBXdn+c4TB4qSjxwyLmmXpUsYrB3bcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Tn3hluD0;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE29606A31F;
	Sat,  2 Jan 2027 08:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=Tn3hluD0
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 61903A005F;
	Sat, 02 Jan 2027 09:32:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1798878765; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4QhgnJtCXdjiOrDFc0+HtAGAb3/z47DuqunGcBaw4oA=;
	b=Tn3hluD0Eg78QD1knPEVOMXe2e+Y/CdCO9TC0PF8yyYxw+L6/5Lw+tp639bNo2i38Tsn2m
	cb4DxUaPGmrVs3rqs1XjHmO1rfnLr3fu3bQNfXJJZWDGOlGcGHaGLhMnfxm4+xe+Gs2MhA
	QWujRF0SjdQvj7uMZtCds310DPfqQcr4TZD9cJbGw/WmYVcSYgy0bs7ABa6+MRG3D3vRvE
	Kj/lUX4MEqCWGgzoGcS6nJT7rQNU9ld/edoT9K6r6YribWEB3R4AnE2Y7YpAlMteMo8+pl
	cmoHI8bgzxQDawQEc9WUrq0nLybduxxwfx8MfPBPQkqQa4M6RTRgb7e6g9isVQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 09:32:43 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tristram.Ha@microchip.com
Cc: maxime.chevallier@bootlin.com, andrew@lunn.ch, theo.lebrun@bootlin.com,
 Conor.Dooley@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: Fix MAC phylink capabilities so that it
 can activate rx flow control
In-Reply-To: <DM3PR11MB87361ACF63C141B48495C461EC27A@DM3PR11MB8736.namprd11.prod.outlook.com>
References: <20261211025047.12777-1-Tristram.Ha@microchip.com>
 <6f142d29-270b-45cf-8011-33021c34af78@lunn.ch>
 <27ec1d88-276f-4659-a180-093e1098b5de@bootlin.com>
 <DM3PR11MB87361ACF63C141B48495C461EC27A@DM3PR11MB8736.namprd11.prod.outlook.com>
Message-ID: <861b7c48bd07ab9f709be7d0f07f42f5@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Tristram

On 23.12.2026 01:51, Tristram.Ha@microchip.com wrote:
> [...]

>> To me the best course of action is tu actually implement TX pause on 
>> macb,
>> Nicolai suggest this is could be doable.

FYI, Tarun is already working on ethtool pause support and TX pause for
GEM, so I won't follow up with my own patch:
https://lore.kernel.org/all/20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com/

The MAC_SYM_PAUSE question is probably best sorted out there.

> [...]

Regards
Nicolai
