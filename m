Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700866;
	b=ZnJNCCcBE7xVMXqX8IHoavkEfnNE4YWi2ZWyZMpe0f9N265ozZ9mRyvsAWrdzp/o2Ixy
	 lB7aDmQ0jXlHmnw7N/7vViaZxcLGxT6PV14tobqOiup0un1e2r3A4Xtu27EluwUZKeU1A
	 m+6Rd5bJuCmAgokWXckfvC8FY3L8/L/QoAUh6jX5ZxFTTcADh9azgzbb2WqO86NtlCOUF
	 VNXIz+0zM0ewctCur1K3uC8SJbrWQVAqexwE7lqsMQ/FBg4Uxor5POc1gTe6JVWg3MZKn
	 W/vIPaHaHDFy0oAABVToYFLEE33tEKjJryFoa4MSqjMLwQMkmvVzKl5hAvTHgP4U8NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m47Wk7FgUV2QikMmvKMJMifvu6gRpD1by8xupOvEc4w=;
	b=m8h8MO6V9gIJae8d9TVGrEvK+yqEV1SHTXvaFru3UY8D67BCaG3SFjZRbQqpQDa5J/rk
	 8PF0I+8mg3WrHTmvLH/ixXdl+HP5WmMz/VR57BYVfJsLnMfHj3LWf1k+Og4/652dMv9Mi
	 QU62X9w8FkeU4obEvnWvA/cVHK5zRlfIFo/8fUyWn5yE77qpBx/18NmKe9sKHQpagR6jz
	 G9RzizZ8uog8Wmypy/gGIXZ3iwtwsJYj/E8+0QkhqdFci2c4n8393ad6RdA99cN+Sgw1A
	 octT3drWefVhX9jUsJX/RiGzAXCUZSs/QgQM3iwl4TmxYzyMThHer2Xc10xkDRLkYSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p14WaenE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E59606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E59606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p14WaenE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso26898845e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700865; x=1799305665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m47Wk7FgUV2QikMmvKMJMifvu6gRpD1by8xupOvEc4w=;
        b=p14WaenEMoZc7AdLwa6MGFQFI8FF5uSH3mwk2DfyY1LBLlZjBnh9phuvI9A8Ew6LHA
         L7sogEDbb5Swt+C4H0HR9sy12UVrGHq4+9gBY8OYfgNCU+aHNsZnxNu33egbsIKs/aYm
         FIhC3MsY0w2C3XOK7R9ndLdEqoSWv3RmHgiGXNH/bmXt2c4e5vc9HQCMC2Vo2giIQiiG
         07W5eWYuTe8uWApaSk/PIocMbFkKHIanxjuO19RaOHXKvvHpRS5c0Vw4gA+6b2nMBQsU
         WbU+iYeyP4P97Of8iE693CmVSj8VnJO26TNqe5K5WsxA6AUH5MQLjpK75f5eRA2V2GLb
         Cfag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700865; x=1799305665;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m47Wk7FgUV2QikMmvKMJMifvu6gRpD1by8xupOvEc4w=;
        b=CnGd0GD+fJRqN1J0romeP/fjnwgIb/PF+o5x/hTLqa3uV9Tgmq0VTSlHCkyNDxeqOd
         cs9Iu7oW/d3BFEHffJpwaP69b5ZqY2uodJEOU75DlAparUiUyGKWuAjSIBh0ftnhTinR
         I9Xzzd0URVwEJ5ZqCGQIgxOpeCYd20OwpMeOJ3lAIhuuibGfPlIRcDXhije4NW6GxvEC
         HNMap62xZj9wJKxK1d53JFjU0h12J/JPhxXyL9NxTAzhkmpUEA5XKl3Y+/g3OH78WdLs
         tEooZbn+ce+5ADx+5n3WF6ZKDXS/2SMxEiTTNJrsGOcyb8hqf6o3/dRcP+c4zHzjj3wa
         DviQ==
X-Forwarded-Encrypted: i=1; AL+hErE0t6ymnBk5vidlXRKA2B9ty9iU2JuvuboJSAmGUVortq+fawmJIoyRBTJEaehY+YmHx8PWm7IjHcP+48s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnrZezC8xecmRD38zXZAaR0kcB5XqXUrX6/sIm7Fl2HVwh9JqT
	Lr/5RQ78lqxNyNiltM3GVcp52gfwXSR5yXg0NEDB4lw4tZAL8RW/Gh9G
X-Gm-Gg: AZFdTZdzJUBNrgRaxVII01nDBftyK5RYy1/HeVeuzP8mcSA/xHJI3Abu7JVf0a0PFTt
	P2m4YfUD33dmdKrJ07gwvSK07hygj9L0cNudRRwm+jqH7QXZDHqP7bZJj0MxGe4DmE3cfW8EIlw
	FcrIl7KrsuWt9uhNpBjFczStic0TFE6vcd970FvXClJDCVsUuMAqDxYbvIP59lMpyjHoLNPylIt
	LrpL67gufXX/lyLobpBpvLjklcgmZ8AwBH0ZCuk5FzRRJ4jDBONQds4XredzokTIczVM8eSbyzD
	ZS/Jvfg9xo8CdlhlDyGXtqkFxpdA6ep2SN3In7dXZ3+EG3NPx6od7FOCDLRDXqzTEhLhV+J3fUo
	XE5qA7XKquy5zoDhlCQlb5tiyOI+3uUw9HY0AzGSIyP/jf/XKqL5dYvgNCmpBIbHqgZaEI9LbMW
	8fxPsI7GRRYN79Jd3gf6ZJ55sz67sPM4/EA3MB7wKUkamjgVtf1WEzSZsv5IWmb705/fmvcR0my
	qZF3bumBB8vDUXaao0HD2SS25ctJrCU5knMMHEmGYvIWQVUarWi5JkLuQeiygGNQAxrDswZhTG4
	PAvV3z1jIKYdlWD9MH9nd7kJ/HKSKMtsIGL1K/za9PXCJh78o/RV8vggCqXMU2YRgyb9PcuHv7g
	gk+1y1Sbfaf9UNqY=
X-Received: by 2002:a05:600c:8b04:b0:4bf:4828:1f3d with SMTP id 5b1f17b1804b1-4bf48282146mr19272715e9.0.1798700864496;
        Wed, 30 Dec 2026 23:07:44 -0800 (PST)
Received: from [192.168.20.170] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm588289555e9.1.2026.12.30.23.07.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 23:07:43 -0800 (PST)
Message-ID: <5439a0d5-47b6-4e7d-bad2-c611f80abebf@gmail.com>
Date: Thu, 31 Dec 2026 08:07:40 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MIPS: rb532: add early printk support
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261228-rb532-early-printk-v1-1-c2b735c07bbd@gmail.com>
Content-Language: hu
From: Gabor Juhos <j4g8y7@gmail.com>
In-Reply-To: <20261228-rb532-early-printk-v1-1-c2b735c07bbd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2026. 12. 28. 16:49 keltezéssel, Gabor Juhos írta:
> Enable early printk support on the RB532 platform by utilizing the
> generic 8250 code. Although the platform is quite old, yet having
> early messages can help to debug early boot problems.

I noticed that earlycon can be used for the same purpose, so please ingore the
patch.

Regads,
Gabor
