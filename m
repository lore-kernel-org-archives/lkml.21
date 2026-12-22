Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969604;
	b=MvsVkBeZmL75+gScfCJiR72JBAggh2/eqbl2diZ/gyfdZHo8XUQOZxK7viSvZBy2YVXq
	 57bGY2Wbg0S4yXE3VHkOiNFAMYw4JU3yfkCTb/Do5Dy7SiKQ325xGIeFYXAwjixpiixrf
	 z4EDDMCjTSjrEEhKh9sY1x8jXHP6F1VzW5+XaKy+QbkNweIKkRabiyhE7NnpksvAbXrge
	 bS/bhyo5bMndmm4896CVMLF1zg+Ka/rgGMwTjLq8JA40mwsW46/s9O+c8MMzNICLCRScU
	 6hGREEg5kXxVpOIlCCZT3sp6Mwwz9LpDOsmhLeRDWwXKG4vfO0rzOWA3xyQgLBjrHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
	b=LsdzX/8sjNY8EIMbCfYZQjWRn9zu2QJxn7mJYy2VdOQPtM886I3ILDFqLbbl/fsDovy7
	 Tm6yddy4w9QyrvIGay6PlAxWQT3MDTLFwPJITEk8ikjd+JComhZe+zoFFE7CmH+N2UVG7
	 oOrtaIDCz1XN6MC76OCsFb14msceH5HFzCYA2pkjYrbhWKU2upc4/Hr72ZGyO5zhfNkYQ
	 yxIYhFVpzEBzmlTx1FC/xVvkPGd26ZIMHbL8c2EGaI82h4bjCBAZn9xxgFgR56L/hqR3b
	 YsLJjoMzOBP1G+xx6oAGAwHZcJY1EB0Sd0dG6YVMADGpP/E/tffjNlamXeDtTjvL08w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIHPy6+3;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6BA606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6BA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIHPy6+3
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso449507a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969603; x=1798574403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
        b=aIHPy6+3msoOcHNfv3zaE7wDLsDjAwVN1Lrzy5o9UEoRyWb3Ptx7VF9vlUBuh53lyP
         doA4oe7g7G9JPtKzuCOupsTnMbZy+pgwO3tLaeFa1fE9iZMT0LVAQNS0KM1/+qi77j7y
         v67eiy07V0HfpMxk5+q9OM/T9HAEdtJ6lN475mlaGhyW17inhXUfiWjgSSwWen20IlnU
         ULucINWQaotozXlGUP2ucZf0wUYV5ABrSH+I1vq5t23M6iB/eyTOxmDXNWa3RljsR02i
         9Uh/wEPWbOK2DTd3rbuy2/wGSJoWnOWehnq0YuMOTTsGQhulaFbVP3PGQnWOrevTTPxn
         EXEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969603; x=1798574403;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
        b=1jUGb0MlxzxwS5SXiRN/bfhcpvNJ156yhb4qvufM14Ic9qGVa6JNFpY2O8d1CAVi1A
         rPyeY60YD8D7BWyzzg+QPC9ob2RpcfWI5wQ9uxgEX/k1lAfsk3tlbY8vhV6eGKnkrEtP
         LZpJoWnNfst4XyjwwINCyqjJfi1ksGxSr356yGg/mWezj7Zk6euHr2zHjnP4vTQefawb
         tIX/un9BPg0kFEOQbKlfca27N1mi5oSg0Bw6jgZl6UDWkf0nnB5qBIZqy5hgPMNgWTTL
         n+i+CJ8HSp2qA6i4y7gwc72HOSLyLOpa/kf5cbS2tJEKdgdZTgh0kyWJSRJ9/s555GW4
         ZQFw==
X-Forwarded-Encrypted: i=1; AL+hErFzBI/Etu9bnQ/1g8DAuwZbdrVvwEB+1BA+xHvaTnVFXizRfBtb8YQaPxRvBXK+MLrCO9Lzp2fTfj1GW8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU3x1AnUCVtS7/gqN6SV0hfus+krkiXUas1LP0AF8bkW1vHOt3
	AqgdwnX0w2YdlENiKgxEdVEbNI8K6zyk+AegeD20XJcRZUowC4kq81T8D3XQG/NIiP0=
X-Gm-Gg: AZFdTZenf+Bq5vqZj8fhwuFbyVxugtLh65oJ7saJjgrCFZAlXi4COJMjGHSoyRRMtJd
	oE7ZnVl10vzCNixRtN5r8DZ15/AcAVDzSzReT7QRCzQhy1OJcok8yJWTMjloVqeO7DxMf3rprNq
	uBXAmbA/Bm1XcNcfLEm70tDrQVNQzUF7KUZoPYhmntF0L8qeS7XML9dU84UybMh7r4IjPk4ijXJ
	/TVvfB6B3stDd5C9M1zDdtf+WFWSssFd60uZiuOD+uJ0YoHENn5wGzVhEu4KdJriZefm+6j3gVb
	tSd+yiQpdzTuhdjM9gHAX4CdfvKNZzKBf2IhjJPPnWl/SYANNswWiSyGqgKZghxbpXo6ID09twP
	sSf3Vi6I13/NnmmT6Etz7uQ8WpcaCI1uMak+7MCDK4lDWQt+ceNk/FK1MqpcwSNohGo/Fg6fgwZ
	6BNv3jYfpctl2hdUjDz0AbOnD2WGlWmONjnXb/q3POZaL3EynCCubhPNImCDTZZGAuaukkisNLV
	sbxkWq0uVer837NL1DzUwRH0BU6rNc5HQe6Qh9VTti9soiwFXxYarZfuAo/yjPOWH/K9dXgjtwz
	M/h6b4PjKhvkzKja/yovKrZDqeqNGe7FIGoZsJrdFLfWHEeiVmRSemc9x2Grg+xIDPjsXmhLOXO
	epycDqscjqokoIinBIw==
X-Received: by 2002:a05:6a21:8a81:b0:42f:772d:ebc2 with SMTP id adf61e73a8af0-430dca379a8mr3189371637.16.1797969603284;
        Tue, 22 Dec 2026 12:00:03 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm9714242a12.21.2026.12.22.12.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:00:02 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] scsi: target: core: Two persistent reservation fixes
Date: Tue, 22 Dec 2026 16:59:46 -0300
Message-ID: <af8cefad-1b30-45b9-b713-d064cd7ae604@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

Martin, please drop 1/2. 2/2 needs a v2 as well.

1/2: the sashiko review identified a problem with the direction-based
fallback in core_scsi3_pr_seq_non_holder(). My reading of the code is
that, under Write Exclusive, it already allows an unregistered
non-holder to issue some commands that can change the medium.

For example, a WRITE SAME with UNMAP, a nonzero CDB block count and an
iSCSI expected data transfer length of zero appears able to reach the
discard path when emulate_tpws is enabled. I have not reproduced this
on a target yet; I am doing that now.

1/2 extends the fallback to registered non-holders. It also allows
DMA_BIDIRECTIONAL commands and can override explicit conflicts for
zero-length PR OUT RESERVE and REGISTER AND MOVE requests.

For v2, I will revisit the reservation checks for both registered and
unregistered non-holders, including the explicit PR OUT conflicts,
rather than rely on data direction alone.

2/2: the new strlen() rescans the parameter data after the bounded
memchr(). With vhost-scsi, that data can be guest-writable and change
between the two calls. For v2, I will derive the length from memchr()
and ensure that validation and subsequent use operate on stable ISID
data.
