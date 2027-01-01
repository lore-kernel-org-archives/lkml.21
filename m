Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813115;
	b=mSOM/tk6/hA9EfwW1jbi5LX0Ftaru7FNyTBD7Jlx9NpDqOxivVPpXBru8x2US+q+RR1O
	 v17TihjW8zG9MqyuVdkO+6P1LrLmvZaOj8cInG/gDnPsoJzfNe3upiU5nJTT9GMqaddRj
	 NA/GhbZL6CNEEvw78dCbnqfK/Y23SD1sE2UtKbRT3U6QsIn3CcgA4Cv9bMcgMKNpWyDUC
	 8l+nhXS5Up1QKEh/AuuW2euE7tOKzzSrBYvykUsnnIgtr0vmQwRyC4Mf4gnV20/CxkFkr
	 Aper+OP8d2X+z+52QOmoOvrPnPUM0Ff3kvcFOCXXtdlRPors4vOm6Q/ltWG5nKkLPew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
	b=I9JII2xjSALUoHsVnUQT9UkIsdcBEMXDgzkWqoZ1TNQeX2iZCXeKnAil+ueX0OWj/lv4
	 rj5Crc9QI1sIOJE4SRnvXzF3f6uTt2Ii8pX01NWw0fUK2upCvJBmpDrKgqm81rPttzO/9
	 IISeN3X714f4qKm8U5K+u0VHuxKwwYfPQFeP8lDFwT2PNwANw2cJWSnKLxXnWh2eMa7vD
	 1K1iGyZDf6m9Cn7BMYjK+yxpcwz/Vovvjpa9RXVopB4RJBZNzAPaRnGZxGPY6HhXp646F
	 No2i046cWU7ClEJR1OkETmtgwx0MQSvSJ1l1lffGjmPhSpiDq7IEkBlnzhdYOyqlxCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqtVv5j;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FB6606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 14:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3FB6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QIqtVv5j
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7607efdb3so77465445ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 06:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813114; x=1799417914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
        b=QIqtVv5jkOgqoTsF6cxRazPVGMVoSHzQzcSYHTDyuUiyNZRgi4XBk459wQfaoiLzmy
         wwtjW0gmECuhl8x1u3juQhEWsOksVqPN/rqX8+zUz+KYaEDkyeaxwfB+oXza0fPqMOQG
         5X1P6sDjR3QXtls981avnSul7+H6xwpeoEJl19VZq8kc62MB/EF/CRui0F7Mpl5Qtadn
         oA2fN1eM/RZjR2KEHck+uQaLgeQFScTf9ovzGrJRS2cuTfoUCX5L8qtCc4VWMjLgN4YA
         ccSTCbceUgWtWybAko3Iy7xry5dE7gHyoUHxMtvEMw4fh20NEU924GaLWnIVREhDRsEY
         WoHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813114; x=1799417914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MM70kw0+DtVVZJSdugVXX3y+D1ViuulQvkN33eW2xUA=;
        b=MUMIJFupM6xGoprnMCdE3A0ZRGZiAVtB9PR3qaalbT+dHjfT4l2OT9lfrolKVX/4W2
         ZEJ4fXbt7snfT+Lo5pYrRQcMAIQNhaMXj3CQIHgpNWsh73GUmvHoXLlWEhHCvPWQ/lv0
         8tUAoXP5qS+Q/eHUSrptJkZo3KiZShtNPDIEveKxbLmg6BL3cAONgOrGATeiT7YLIjF1
         +a4z9sWUJ3ZFyb0bEKBm1aQ2r3QxpN0+EcXuLVl7X9/CPl67graVFVOMtSD2kygUMZS0
         Kfb4KNcHGSxG7/hVwkaeA7fEN+/r+75VmgcWLbQ9ToffRzAWlzAYhC/uouhJEMldJ1ia
         xX3g==
X-Forwarded-Encrypted: i=1; AL+hErHDkaUL+GrClW9hAjZitrXoR7JMxRfnXpKJN6q6PPyOImiC6uXFxWNuHUUb2neZfB575G++9gYH9xaGGy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcybGpm6vv40wRJfFKQXKGEIEpEgBuJ7DkpJ7775hGkDawHc+0
	UfbjIIepaZv9/18gdPikAbIvr0VClxyjnv4SVFSVu4PkuYG19AgYxMJW
X-Gm-Gg: AZFdTZcv8p58acJ9hitCpx8t5aG1OH9kgmiGe2yXvxoJtXd8sc/g8G5AoQ+ON74nHgq
	5U6soLAb1oty0VQNDlNe2ee1nYDRbqk96eCywS+yWO21NburyPIFG0A1N9TTJjgji92+2HDcqPm
	elXa+nYbdCWjMuklwaVIMoUqfGR6kE9Dm2H8G6aewAROTORUASHLKbjIx9zWFCiIUWdFyB3T4z6
	bB4kYNGq6E9UwoEijb3U647yrmIf2DgjoFdf9zBjx7+6061Y1aSB7heirm06EmTpI9dSVA4F74F
	iJHQ2/c2fsLA7iivgCeMP5KgW4bFyEvUGbVxz593NI8ZAAwlyTacplkM0AA8bMvL3Ou3PW/Vo70
	bYoB9afjkACi+rNfZsGxZ5Liuyf/0cEOXxENL2izjbq/c1lY7j1m1SgxqJJlkwFFUtM97In8d5n
	lC41nMikike+Hm2s1KJiW3SfKMlyMCGKMuhiJ5GiBvp/k6JUCdFxyaRN+e724vPO1ac/RloTx6B
	cfxSowur97Ul1GvPz+x6NcTiaycVZX0ExOHepyQASI3/t9ecdyvuhq8wIEblyzqYizXEErwZHXB
	Szr5mEZO5qNXAUql7d0/MvK93eBTe9rzxA88ni6NFhc+kA==
X-Received: by 2002:a17:902:f78f:b0:2f5:5142:bb5a with SMTP id d9443c01a7336-2f772385abdmr251677695ad.52.1798813113888;
        Fri, 01 Jan 2027 06:18:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] nfc: llcp: fix SDRES TLV list leaks on allocation failure
Date: Fri,  1 Jan 2027 21:18:24 +0700
Message-Id: <20270101141826.1960754-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Fix two memory leaks in NFC LLCP Service Name Lookup (SDRES) where an
allocation failure returns early without freeing the caller-owned
sdres_list / tlv_list.

Found by code inspection and compile-tested with W=1.

Changes in v2:
  - Patch 1/2: set rc = -ENOMEM and jump to a free_list label at the
    shared error exit instead of returning directly (David Heidelberg).
  - Patch 2/2: no code changes.
  - Add cover letter and discovery/testing note.

Cong Nguyen (2):
  nfc: llcp: free the SDRES TLV list if the netlink message allocation
    fails
  nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails

 net/nfc/llcp_commands.c | 4 +++-
 net/nfc/netlink.c       | 8 +++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

-- 
2.25.1

