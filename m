Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159846;
	b=yYnRs82AFRt6WthnvZ8yzUybNyvNhBkgWvQd0pWUrVVSc2JVxVsJDRNk50DpMFx4Da9O
	 u/1lLuR78Zy3fHg4A4A74qa1xt5h0R4Tc5DVPfxMwDZda1ybQc1EFI/xBIjgRzI/wmTFt
	 0uo6ZNKPZzIkAabdNdxCTVO6JVYPLSHneXIt+7xMaEp5BsxI7SMqz3pY7R84Y2Qg8Ghxz
	 zOLO1GVS6pZMhyUO4K/M69n+I4fPPhhWpaVAW9Ro7aM6QbSdDx9Pfee3go7qEC+khQ+Ky
	 lklyinZtq6t5EkKM35UtMX7e9Lu+lT0jYv1Cesvu94eoQKri9EwiWXDZ5+fWYI9o4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LDywdkyX9/dgrz5lhNK2Dh2/oFGy8yt9MSa2+3Hft44=;
	b=f/9xHD87JEo4qGq1rXNpqDzS6N5/Q8n4XWgUCc4EGxhnfQ/wXiRcvB+lzMYCFp7w2zK4
	 IT68Y375cC+4pny2JDwB/KpEyLetafxTlYvv/EC39yOULwsMMv4JL+S/vyrCkw7BmGF8X
	 cMyujOeRBctH4tiHO1nQeQh9MmqMMpVV3jobW2SLFPml+1ZbMnldtfGaUVnakhQTH9/BQ
	 X8+8EJ/BhqkIaaApYOmyRMSaobIAPbVrE0gcwvHFo7ludRNgIQKX6LtgItbGTc2oMpNLq
	 UPhzoAZg+8EiscJouottaOIOF3pJXSrO31mc0uQXaC0RzkZ6iWxOsNEfEVU/Z65i0KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTgkONKP;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCC8606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTgkONKP
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c3a4fd22deso18321561fa.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798159844; x=1798764644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDywdkyX9/dgrz5lhNK2Dh2/oFGy8yt9MSa2+3Hft44=;
        b=hTgkONKP6nJ8mvAV8cfKq9UYUCvpeVr57ikeeWR7vNYb7+VH+1hUPdIEuFEbAz+NAt
         iKyilXijCLW+3csEqbeQzTT1/4u/fkLA0Jo/nfilY11N5o47Sv1IGhhFQ+a9VStl5Kwg
         MluZpEREt4YgsFoqDu73RdU+yaZqjeAVTM+QxTYUpdBEJVIjKbHxrcKJ45iNMeABzw5i
         FAxT6X1V/ELt3gbx2fquvflyFj3h+M/sAH4hFYpnfBfpcVV4FOewfzwAaGcrLlfee8cv
         Kf9ANUrtYl7G9GE8kVuCkfbkCYxvOp7zVPP/Zs9FeAK/OJB9zyr+PK2Ydk+gCgZbxnb5
         Wg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798159844; x=1798764644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LDywdkyX9/dgrz5lhNK2Dh2/oFGy8yt9MSa2+3Hft44=;
        b=ok4NN35uU3rHhZUnjIa32L1w7jsOtBWh6R2hLXx8nM+oImP7Ovb0Uu9OC+TT9Swihs
         ZJqlc0nNJKZvKmtKQgMFmpp2jG4wnfcVRpkWiGBXjICoWPxDGK/6gzW523wa7JOVjUsI
         HaDb1UGZPtTlN6QVqpym0TyrkYR2FFccz2slDTBtXXK6xmJqfdH6opcvhyAiS4087mFC
         9rLOSi7PNelwllOxpZU4vC9qCVtoKBuAlf4ybXbnDD2u1kGNCwDNTp6FFsfqErqdl1/X
         OCcZv0pweO5TVcYHhn5occp5ghV7A3OemFoo07wVJG70GUjJuFZu+XXnFoRAOtHFh3ZR
         tV0A==
X-Gm-Message-State: AB4q+uFzXAWUwOGcdtUJkZeuyr+REgzbWKBpOVmxU+ezDjjZ0fKiTwug
	qgQIqOZmFGJXOkF3wccbVF7yr3u1HC9wXVWB7hjUcw7OtUrMvwOy87ad
X-Gm-Gg: AZFdTZcg88BjsTxYCWnMikV9TOkAf00Rq7Qhj0ecRqnJIFuH20KA2yuKNETB0cXeWTs
	leR9LNCCIr1/2+PH4VdIxLqtU4EJOyCWs8IFwcUif6QxuT6HJUeRG2j6PtzJXwHUJYc+odRRGoD
	ECjhcW6evZQGQstgrtruTPfynmJDB+lPtjmKI/NaVKC786lNMTJuLXjr5hoWr6jpbOLFXzD1+3S
	tJ/4XI5+Fdh7uxJrJ6Exz4s3vD9KoZsrsikcrJFKwDEIXILNo9J1eH0aq9ccGkCxGIVoiBwLyvl
	5IiVIWgZLrw7HJ4uyNzsCny1LYLrpOI51ubH/SnbhYxGSOkIvarkT1nxxMlA0Cub0iVq1ycYlOp
	vKzA9hM4310gHESCbBhf/GecNw3NOCc9+Lp8fUWG/9jWlEkKfCOIQSlHEqtAc/y9yUnnbJUhmgy
	LSQ4tmup1uFosVOm3JaVqihpj84qoEultSfy+ThNICXli5uiu8BfJfiC13AEj2X+KmHKuSJXKO8
	wRFYkkfYbwPviwFA36ZgasjRnBSXdjKjXVEXD+ogHEXfwTbrPrbdhv6RzitRWswzt1H1CyCiDvM
	Uh/cz9Z2QLccJWscl9NfVnFlNMSEobD647yLD9grfR8D9Wf/bZTmsB8RzyQ9xYeTAHSNj/2p6Q=
	=
X-Received: by 2002:a05:6512:158b:b0:5c1:57c4:a756 with SMTP id 2adb3069b0e04-5c5a3ae5954mr2170945e87.9.1798159843776;
        Thu, 24 Dec 2026 16:50:43 -0800 (PST)
Received: from dschervov-lin.yandex-team.ru ([2a02:6bf:8080:18d::1:2e])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5aec92b76sm1486342e87.71.2026.12.24.16.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:50:43 -0800 (PST)
From: Dmitrii Chervov <fary.ru@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf build: Allow NO_LIBZSTD=1 with shared libelf
Date: Fri, 25 Dec 2026 03:44:55 +0300
Message-ID: <20261225004455.2557431-1-fary.ru@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
References: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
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

On Thu, Dec 24, 2026 at 1:13 PM James Clark <james.clark@linaro.org> wrote:
> "perf.data compression" is probably clearer

I am grateful for the suggestion, James! Will change it in the next patch
version.

> What's your use case for this?

Actually i was working on the other issue, and while fixing it my eye
caught the comment about "NO_LIBZSTD" flag. This was curious to me, so o
go and try statuc/dynamic builds and see the contradiction on practice.

> It would help to put it in the commit message, even if it's just to
> fix a technicality.

Of course, James. I would add it in the commit message and remember for
the future contributions.

P.S. Please excuse me for the message with HTML...

