Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462164;
	b=R+U9T1RNghPsw8dHdyFyBjXd4QCJDXTv+1zrrVRk/F8l7+2hlNdZmxZzJIYdwMCTi86A
	 FI7C78dWeuTH08psIVyBh0ZfKQ6HFYtHZmXy6UKZrfVxdIuAhbyKYe300YLn50WPuPz9d
	 yymOQAoqvaggpl1mCRZ2oOIdQ/16bU7WOAMrfs1d/GuUbhcJqkOMus4VXuYzrNv5fFTAM
	 eSoCU4emahOVVoZhaEoRDM62gGiUPc3FXuB49hlsqLEzbjxSxxri5TpTywfbhaJeW//74
	 WB0TalZ2XNGCbFgXdYfLXF0HcW2wSJnT/PnDyDeI1YGAaYco4TwnEk4R+fwK5xU9Y6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KfEbT1RAI5WwnmRNgaysi6+m0+JXEO97oEwfrwuedOo=;
	b=uqvFSbvSRjW3z2th9/oXv7Rliq5OhuYouA6fhnRv1YWtFQrDFlLNHpyBX7YQ9pJC1gsY
	 oYlhUnBahSD6WpXrkK90UQJc83eBINs2O4MysFH/VrRj8Opfbouw4ZG/t+szdz9y4wxJX
	 7MuUns0mEpC1+8xeu1BhMnth9ReYuPlSFcKEKkvpD3me1wzoao+Rzc/Oh+wLPTFmsg6B/
	 b/kmYieFcT9CCDELINuhhPW4+b4or1XLCa5M00mZjX1da6fYeYvDimilHdJfEK9rhA+td
	 ttCwggsxLwleNdKsDiOTrGQD2lro89K0Y2lUeiv8rvtZxAFzgmj+8v9e7AmK95EK/Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2pIlxG0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97CB606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2pIlxG0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1018416f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462162; x=1797066962; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KfEbT1RAI5WwnmRNgaysi6+m0+JXEO97oEwfrwuedOo=;
        b=t2pIlxG0/AoJK9f26T0bZg60UNTD1xJRDgjV54/aqD/PebfzMzoPVaBkCyBymhwF3s
         M5LaBjkwIjrJUUGhPG203Jknp6yRrd8sEInTNGsEb7lG6xxhq1W5CCGvd4yiXH7CrSwc
         K7gvFRO9L60TS7yYWn7XJsASSCCbxa0GgWjac2v8TpWCKR6TAWiuLB1m1TPSkxS86sk3
         NYDQeGMoBewTU92EZSoI+SrZ69eqJNgqGkPu0mifjAL6eQXhBuRgXY0qUEVQPmhKf+/T
         ZpIOvoh1ZZpcwjuCBg9PzzK9nWxGb4XLIuUAGWlAWY4cZwZTND8pW1Y+E8VmdDqd51ls
         6+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462162; x=1797066962;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KfEbT1RAI5WwnmRNgaysi6+m0+JXEO97oEwfrwuedOo=;
        b=ryVUagbTsvZfh462D/0hi0cZ9w1AzXdbdGo0B5ztujGCc4Vwf8jVF9o2xmS/pIKEwr
         wJBvU9ySK9Vp4QazU+OE2futJliDEvCf7TuaL90MRh0oUv/gxXR6fu0WWxFMLZ8ayqDA
         +oobVq9C3D0gM/1yJh2pgTIQC7nrAGLSVVNulMJ2rxLq2yj++Yx9mruKzH9p4U2E2FCu
         pyqhvfzHNgJ8QyB+IdQ0L5tw3MoYbx+0+XZcPH+TdFR44AxPY47qkytCrud0dMB9QqtR
         uoHOumfVsxruOFwy0uOBSBAP9xI7pc2IwgrGR2hJykmTbidVWj24QZ+T5koBeQnEtBtO
         gKGg==
X-Forwarded-Encrypted: i=1; AL+hErEo0n/C5mw9DDWiS4sP+tuO2PJ9f6vgqdiNkQBSwWUgWbfKuWhqAmKYggvBIiPQCPicCojC8FZ6Gz2TF2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjnCReLD6bjdniqgbZbuL/FRpH8/JLSEafLrcxewZ2Bf1oCydE
	mT9PgTwwXD3kVkH/mRoc/ZYbHNh1zmg4jFbPRhzY1aGDymWgupR+YOkw
X-Gm-Gg: AZFdTZeg3bSBLe3KduIVuSZ0bfWPlFAKUDBCP7Lh3UYxwDgsXcmOiV9aDJDOQ1kycsr
	fAVnAxJ+6yhfxRLGHAWwnX7hOhBB9+11zmnSBypNbYht98w6SwzUoMPDbxU9sjAQQD0+G1WdLj4
	Gzzv7GgqZAwm3iage70Dte/gQTqgvEp8i1tqCVPlkqs3cON15yy38QSo4u6k//n6YZkDoWGlct9
	P064ubcd4BHhGLmRugqQDz6RPnDPpOVWf8JscT3fomVj7xCeowauoW+5jfnG2PesdS0KF/lQgQn
	022ZHSfoh/T5Qs+18YzcJ/cie+P5wHA/QjMEgpTQVXJOhzodws9aN2d4Njb1t5TrL4Amd46MS4L
	7bbsFLekLD7qjrseqDYOefBzj0pv9R/uwsnMx4q7Cuv0GNdKZaw05VAq0e4iPMP8RYY+esevqLZ
	0zzK9y4UInga5bfopHkZns/MmbWBk8O1+/Mtexk14XT30ZQ/vQifaDP+5OwSq6cR20IoxaIIhqf
	wSsbebex31yh7aJqYZ5rq0enHh8dXk5DY1nFVdSSiPNJdP/IdE+b1uQo1o5DM2ERXABG3Gx+ekz
	KsrCXrUp8ZADC6dD4SHMlmcC1756iuKFGSMQupRGMfXaMS7HiEBYjX/wELGfMMlBQ4v6lK6mStp
	Tog5VkDtqDmy02crmp20Au46pMZ6dnxadlg==
X-Received: by 2002:a5d:5f51:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4d1e23603f7mr8044012f8f.1.1796462161970;
        Sat, 05 Dec 2026 01:16:01 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm9349174f8f.14.2026.12.05.01.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:16:01 -0800 (PST)
Date: Sat, 5 Dec 2026 11:15:59 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Jason A . Donenfeld" <Jason@zx2c4.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+fc3b1b923a16043b9d3c@syzkaller.appspotmail.com
Subject: Re: [PATCH net] tap: don't take consumer_lock in tap_sock_destruct()
Message-ID: <r6b2urozmoy4m4ika56lz75xd6poyxjzrq77ss3nkwe2dgf2ho@cvgxfqgmjjam>
References: <20261129155930.234768-1-ngocthang2710.1999@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129155930.234768-1-ngocthang2710.1999@gmail.com>

Seems like this has already been addressed by commit b0d3ff0f5a22.

Best regards,
Janis
