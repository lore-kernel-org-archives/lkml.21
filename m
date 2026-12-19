Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641922;
	b=e0ydETJI+SiuxeHpoqSMq4IXnuqvtCvu2tJAo3WSALcRLj9ZDzkX5nuZjhCogJ4zl6gz
	 H3uo5rtRBvNd4naXAwSBty4WHYee/4qIGNBmok9LT17Q6XAw+GghEjmtpHvJ6rYNmjz6z
	 N4KJiT8E9HecYl+FPzcZsbAkGoXPx2MmpzLxS5wW1mtekGjiMu8jIqVL9pDpxXju2b/31
	 frKCPxqMkHP2HprjfSgM4gw/ayM03wS/sKPu4p4x3vZFo8ODs+sbqHd2nhNyDIbhK05WU
	 m0TY3DT0hhTvLUf1XB99MFhFVYBk0ackVVehERLfNyeynkUkUJ7d84/aZw7qaVWnBFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WLJU0F0OGE4kdZqZqvS5+y2e+oE9hrhj5kFT7w6IzFY=;
	b=5Cp/ztXMhw7IwnYlRjrH1LfcERKOndjkS6ddpbb7WxV9c1RuLbCHRtW4b8elk2Yszjwj
	 t0nwczwRx4HDPeOWS1Id1/I0uMhpTUHFU4dFySfwhUuLT27aOu2U6C1vB4HVE5G6VpBpJ
	 e+FWQsd7BANliiOXiNHcGZrHAO9cHx4YyMMHhaLuOfXcXnG5GKOv/Z4AOF9HZqDodV+Pc
	 /BX4gS9rVchLJCT1I28qv85GOkgcGlhAK+6x92ahRiDKPo5vHKNJlhu94PzKxHIbdVM54
	 waTlwAdyV7ce7r0771Q6mW/XIXAyKgWb+G3pykCW8u//u83Qi8erY813L1gH2ljshFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibkTcMUH;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E576606A339
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E576606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibkTcMUH
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949589c1495so225913885a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797641921; x=1798246721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLJU0F0OGE4kdZqZqvS5+y2e+oE9hrhj5kFT7w6IzFY=;
        b=ibkTcMUHNW1CMVy3bc+69piySJTZrNdNcOCAv+DwPXleJ+5IK5TIbu28QJZFAK58Wp
         Si1ycIMD+Z8GceE0ud7N5BmLEphJjTbPgyFTNLXZESI/Dm5ozhnphqHDmdkjFjEvHKpz
         cY8oDrP9BBaj007FopJFDwX1MLarxNAH1JaNQ/4+XjU0vCZvSaUWaN1+hDf9lrZXHwbX
         6k+/oTLYT9z8YtN0d7NV94kyrkSAojIvAUbj1WFozHPaGMhzo81WabNGGdsX9sp70uBZ
         ofJAfSK2/13pz2MIx3r0CS5yJZ+PXtkGarrp0iF7CcnRk0u6v8JK5SOUQ5ywkpuRg0mB
         s9lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797641921; x=1798246721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLJU0F0OGE4kdZqZqvS5+y2e+oE9hrhj5kFT7w6IzFY=;
        b=wo57EncIz8EBwTiDUCTojSvCd2faWURJ0r00sGfpewIHeSC31PB2zqUY8fz7PNJEj0
         oh6C35z9ufZvnuZcv2t0Zvxye6SSsj9jRGUxIFeE+Q2eh5Hiusrl0T5KabX8WTA1JEz5
         MqDIpCQHr8C9zIXtCKt8Mg92lCAmC5VDcplGffy26NgAv/v4xreRKwgXd1D7ch7DHEoP
         ElwSctDP40gvZRhpVs4V6w0dFWxP+kcyueHd1U9OGix/XWhYjiXKJgOAcmZQqHxzOPO4
         l4BUmK1FT/ZRy0pSP89J9mhrbYQixCKXA3Sfi+klxPVwvnzp41dkgh0EZwrz5A/YOkte
         zg6w==
X-Forwarded-Encrypted: i=1; AL+hErGoRNqoUf7AHTzUPe6kaBDPqmuxDC5tCiPuJPM3kNjqt9h8i0E6lIo0wV6OIKq3oRdwE0UmNc126XFVZMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe6GiJJGXpRIhoZ7YQpaWeM1q7jGZVYNFZl3uaQBTsg12wZria
	ttHSzZ+hPe6O7E+Lret9U4eHAQPY14kBXfM2iOp48ob+wks9PmK1o/b3
X-Gm-Gg: AZFdTZcHnzabOEclkoS313fs5uFoc00i9f2ITHPARpfll5ltrvLiMIhT0Ian3Nh/0tz
	nkJb1qY9N+66ISGeTqqZY+pRvkMmtqFX9CK7mXMzrSDKggtIY4MhynDBqIBc4Jt3Rshpf0yleHB
	1+clcxc9EKxXGuhhT9EBS8vsvsIng4SV3H8P8sKGURcp32U8NpFJ/Yq+b3DB+V15ac7gO3twGoH
	tpec2gV9WVcuKjCjAeRQ4dqK+4WrRSPCikD2lOEBY5fD1Xnq7e6vITkt6IWm9OkpE3GGS8hkyX0
	sXwb4gkh289UOzb7vsrqXPWryziqRi+aIEMySlq2TmwdHBU6vZZ1nq+cqPeCrlK3WS+jMQlci+v
	0O2JODy/NNBgjNBUELZ4mVQsfV+QOOYJs6v2MKfO1eQvSikN0lWOo7kMWsasPuK/qPy2Ya8uu+w
	QhwO8aDG4lcHO4FapFVFk6RYX73NgGWxWvdcnjdTLVauJsuODB/xxvS67Wqfeo4ODJ8wPVRWqSl
	+KZW+XrPnPgggePpp+LOn9lc7IxM8+H1qgCoTqWrD5/TwXku2boZJFPJp1C0iuoKGfEjWDFzFYK
	s0hZl5FIy95D/RM8cyq8D3a0qr0vUrl8YYMIeD+j0Bv2BjlbYQVQQxc9k7Oi5XsEGC5s4Smyd3s
	YfMVF4FGHnqSvbO7gkTZwydkJkp3YscbUTcMXktZWCd3nyLY7x6CzYhhIIQ==
X-Received: by 2002:a05:620a:4711:b0:93e:bcbe:f709 with SMTP id af79cd13be357-951dd5b703fmr59852985a.16.1797641920839;
        Fri, 18 Dec 2026 16:58:40 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01cd4b7sm17006985a.40.2026.12.18.16.58.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:58:40 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] btrfs: don't drop noacl on a remount without acl or noacl
Date: Fri, 18 Dec 2026 16:58:36 -0800
Message-Id: <20261219005836.91495-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <0694a7cc-cf2e-41f1-bd5e-4dbbda284178@suse.com>
References: <20261202002243.72027-1-evanfengff@gmail.com> <0694a7cc-cf2e-41f1-bd5e-4dbbda284178@suse.com>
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

On Wed, 2 Dec 2026 14:01:44 +1030 Qu Wenruo <wqu@suse.com> wrote:

> Will push to for-next soon.

Hi Qu,

I do not see this patch in for-next yet (25ded2c60db9).  Is there
anything I should change or resend?

Thanks,
Yifan
