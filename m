Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526805;
	b=q/DtYTxn3m1lPgu/OYOeeKLS5QJZ1Gj3FBMXFNuPD2HZU/jPCADHabTEw4TadkgUaeG+
	 Tl1sMWgdYOhndtSolue7TrR43NGVuJso3Nby73cIXLsP2mw8s/tyovImFBqt3zOhSU/sU
	 MttRsTY+7Zf8YyozUUv0dq4MSu7Wu2Prwf9IOos0onL5S6I7yDvbFgzsoG1anq/Q8Yt7U
	 zlvXwudxkrKpLLqAcoP4t7QYPTac3+8Uuiu1HReIi8v14hFM1guCDK+LqVYO5kxETHiE6
	 e7RsP2GN4PgJQoEomf/tZwV+RVctGFKjAloVSYvFsesGiLBjDl28KpIEkLRtsDtbqUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
	b=zDK2q5FhTM5k1Kbv9Yrv7Nm0GOu7e3QCIAsZX5WjLE29c+h9wBoMX9BBBW6vdljHRmm9
	 7yXTxe+yF1M5nwKh1cpVsgfvvF/29gR0+3H+hWaqOMvpaTtKZ+WGN1f8gXjGJdbJ8JIe8
	 wCrD5xgxl/T7/iOXJA69fCQiMZlkSQZn/La+N3hp0Q7XrPAVqpA3pVmB1GiPJHlm+DLt3
	 7RXTf+oDctHynksh/189stBb5lG7aJ5Mmh2VhLgPreLN/GV97PMKl+NerR2Mqwohqgor8
	 dXoPPPozpNzM4DQni4vNs6y+Gzj6xisOUQ79RPmp3zXE1Eq8Vvo5TCiyb4RWUEvse1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EI3G/tja";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8083F606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8083F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EI3G/tja
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so9307085eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526805; x=1799131605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
        b=EI3G/tja8cQlbsiAKiJJ4O2/OO2xTmsbc2ATyxE102dZx1xcV3jQEyanwnACV/ZAkj
         LCqnCyuuD9A1x0OJDAHBuQpYDfD3wIvPYdppcHH9uCZodIe0oHlkaG2qCqghKqDcFn2a
         CtJrSXr15yYsiySHItFpmO78duCFNEqUWNNKYIpFJisdcZpRcfk2A7c/qcKj2p9Qsdfu
         htdng46ndmXeOlFUHyKO2pNvzckwCxoBBRqoQBO4AiqT92f8pR8kusFR0Y8NOxRU0bpC
         CWK4mdYHV756be78nJ4mXPxwgFwcwC1IIn9V9HWO5HLtku0wTw+E5B9X/CjoJ2o+cJZj
         68eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526805; x=1799131605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZaShBfqHtn2nY3TQ42LIbpMc1CCBCEdQHsNGoyuXhnk=;
        b=Y+Y+pe42Tq2ewZSdfWCThvXR3wTKnxKD07ceDiECSptBzctCGe3WJv3fkM5nV8u/rL
         +qSufZfIf5vAcfxtXcHPB9IHjxR7/lJx1jiwKUldOqryF6z4G7DKouK4/su32uA6/YLR
         S2MLkkB355L17eMud6A761n+pj5xc8k69dZlRmhI4ipqH8nqkz2nEZi78gFr5wnirRhh
         DabCN5cy7xNWO+XJZnI6e37FEdfvxQu3uH1Cx/ZD6LrQXXHRuwC+EScWV1e3QtCiUK7T
         GIZwi11bq+iGBPuRuoOkTvC1l7Jc1RXnpEglQHNIkxP5yTZ5oNO0AxHtqxRt3myWg5ab
         8+NQ==
X-Forwarded-Encrypted: i=1; AL+hErFQtpSN6VVWsAcSuSKcGjzl1JDnwF/Es+Qo1PyS1BudylmmK2+u8j3eVtkwCNgDLzdZCE1RU7zTHiYH9nA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf1hjEWhICe8ruWH+L1mOzkJ82SIclGRphJlP6EQmPsM3gfjnn
	/2TlNMCusY6KrZ/8X+zXLIwsyf8N1WuIVIogwKQW/K5mEMoMA4SW5jWK
X-Gm-Gg: AZFdTZfkx5E7qTO3XhcXD2tdZ7hPexHn+BU8N4WWyXo12ubeVpSoIXEivphuq5cFUMW
	irpePQ6LBfkWVj9qBuo7yVUvIhU27Sbs1YmXqQd7d0sPwZ5/A3yc00KYOtPhxZ6zL8liF4u/xqy
	LzIhwINMth2Z1dJAIWhgoPqivULd4l1jvUskNpYaydZwat/YXG8ZlpduaBGTJwfQdSizcGCgOoL
	evl6689zWAw8W2yRexOdEc3qL5sUN6yUuGYqiOLkp7WWInp4+ohIqghaBhWhhOEbofgjysJVXos
	z57QnicqTkyIOyiy/zxbjSte4lCZqiTOgScaeXrYEOxSXkbM4VxJwC0tFhbB2k2Yl0SsIICqZVP
	baL7S74Unx+PsR+RD2Hlh3l2rBoe7OBsNyW4o9Gxl9SbqZCNKQ1PGwvX19cTHcFwP8oKcmqCuay
	xHuxajnocV3Lv+m7m5YHWsRDEpFworWbW7kE7vHwS3RZaG2Bz0d7aUF2p3fkA3cnrymF8Yy0ofh
	k26wk/rr3h624yxqrg/ETEd9zvjCTBI41yvd7FgBy8NIRKmHoQcsdbT+54HqkzS0Y1OrHtMUZEf
	BMXAeoag7XZxj3m5xRD1kTrMv/IInmXAO2o2svx+McJtWxRP48P6RCZslo7KvTiJIz9bc+74R9e
	VVpJzeKYpvckmWXwy
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr30025016eec.12.1798526804593;
        Mon, 28 Dec 2026 22:46:44 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6960:a960:f197:a848])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm35820131eec.21.2026.12.28.22.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:44 -0800 (PST)
Date: Mon, 28 Dec 2026 22:46:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: tom@tom-fitzhenry.me.uk
Cc: Artur Rojek <contact@artur-rojek.eu>, 
	Chris Morgan <macromorgan@hotmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] Input: adc-joystick - invert using axis code, not
 channel index
Message-ID: <azNXTQbx1l9MDi8a@google.com>
References: <20261229-adc-joystick-invert-v1-1-4c5d87556c34@tom-fitzhenry.me.uk>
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
In-Reply-To: <20261229-adc-joystick-invert-v1-1-4c5d87556c34@tom-fitzhenry.me.uk>

On Tue, Dec 29, 2026 at 01:58:36AM +1100, Tom Fitzhenry via B4 Relay wrote:
> From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
> 
> adc_joystick_poll() and adc_joystick_handle() pass the channel index i
> to adc_joystick_invert(), which looks up min/max via
> input_abs_get_min() and input_abs_get_max(). Those are indexed by the
> evdev axis code, not the channel number.
> 
> Pass joy->axes[i].code instead, matching input_report_abs().
> 
> Fixes: 6560cfcfb465 ("Input: adc-joystick - handle inverted axes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

Applied, thank you.

-- 
Dmitry
