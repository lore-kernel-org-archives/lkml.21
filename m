Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479477;
	b=iPqpfn/yR0VI1s5WsRIfCRA/MmnwqJD0Cl7XVTr5c+EN4Qw8U4jYVsED3XFfgbLYH6as
	 25Kzi1amlcShF4blUunolXgzhYO54ru5zpIx2AgUlxAaeqw5B1d9Z3QH0lEwCzfqnxlsX
	 HQFanH3aMV+pQ2O1ynORfmXdvGQxRmiZOMAjj3c44WX6UxGLFSuJbSrvPdLuua2T39mXg
	 8Bw4xSWvodpauqI2zp2iCnRXVIwI1IwpYtQZ0Z19SD9UDBvj6LibAbAmUdDJARDndaKaV
	 XCDE/ymoGvLikH1LrZUeJ/Gc95q0sVsVdtyXlh39V3xgoU7JQuvtXHHQUP57NEUHmuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=yelfhIDvzx6g3rPTUHBrMawg0kqp6AMZ3WuNH2Zpd44=;
	b=4FL14yML4UPjzcNdw2NA8t++jxzCMiZME3brdoaTP6N0jGiXvnJjddVLG6sD2CP5PI29
	 +Sz4fBX6VjcX2mI1AUQ+0US12aspLNN+jpHYiPEM2KrSFLKmx4S8MarANAHF8c9gQyZ1j
	 Lf1wDL14+nFnsmej3GITxeYtYe6titSXOjYmJBZvvCBomk9C1X0iiEDeF7Cqg5pEdCMKk
	 GGAWSMuXKueviM8KbWvSkCsQfCCKK5G0ByffhRnG7OtySxynR0+PmXLncH+0P7sARiugm
	 X8Sa51BVjHnSytOX739oZ9zdH1+II3ZF9i68CrElx+TgTW/nLMiCN9U6leQC1ACZCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tavVpOND;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD25606A33D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD25606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tavVpOND
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso1832913eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 06:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479476; x=1797084276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yelfhIDvzx6g3rPTUHBrMawg0kqp6AMZ3WuNH2Zpd44=;
        b=tavVpONDeNOOrOt9TItIx6+8bRknRjLRP84AqCwwU6QKbX4PMgrSeO6jufyg1pPwLW
         2qRMA8PGHm5Qh+fanygOkesmcr2ddXi3KeOVx4JUiOWo16I5C6/YGNKS9nispniAq4w0
         2t6rNSm3y89GYy/U3YN5CKXlEcOHjIV6mWnA01vab071j9wRyCJLo4gBr3lH5GZgLwGH
         JqMbzUMHeZ0tzwN3FlHNhj8q18IMmKCvzrOE+p1Z3AxlCMOqqlnenSMYGVB/xNV8eCGK
         KUna4Awd6lUmYDA47KE9YWHi61cHdiL4WlXIyx1+XD6bySGwn9g0PJfGxwIZlYXIuEqS
         hRSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479476; x=1797084276;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yelfhIDvzx6g3rPTUHBrMawg0kqp6AMZ3WuNH2Zpd44=;
        b=RKn1WndZVKDCr4yCB2s9JtFyQO7OtPr8cy04NVhL69s6u9i8Kt/UOTv0elcY/VFDbo
         Qpl+PZXqnD99r+dtepvWbFIZEREtsICZrvCnnnKZWkRlfrUrJ8nR+CinhOtlZeu/NFhC
         SyIPfql/klzb7GHtD1b2kQ9Zco6xxdtXN5mPO6ENPFOw7jYMp76chwMD3QtRs7u/dyuI
         mw7qsYJgFWsv3Ka8ERYSnfAJJ1SLO4kQCwhjD35uJoz9Ibk3ImCwiEyU7S6AIbA5HLzS
         +WwfxmlkiVLhIoz9Ejxt3ifX0y7aY5Bi7GlN/t3nVw2a++ErE5NgVSWRx3lNoiVNskrt
         B2ag==
X-Forwarded-Encrypted: i=1; AL+hErFj/7aN+BxV/k8wPvm62LGUbWohKWRuF2+yWyO0ZAa38/3VKzhLeJUxyUte8y5WzsFnNX1DdxonYarzq0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl3JZacrZk7zg+4ske/OlIGymmLFRJkgQL9Uq6+CFa9TyK4wTd
	Cef6zPTByks/2DyL1hbzUBtcqk3PuSqG8ZgDyXsLBErw4nHuxoeDthvpAyK4UW7blek=
X-Gm-Gg: AZFdTZfuAF0jO/q+wzdD5wsX9JI1PUKvrr3ulM/srzGCGO/6AHj4wyfvKl84KzbHrXh
	Ax6IciYtaCRH54B7k5FAnqPyq8m8hkDHZEJUrqupuZB+0t6+SkvngKagvidxxCAQi6HzuRB86Sl
	uR+DSZs0Vt36HvpjBusurRUJPeYEuQ1OlX4auRWs2+Vv8yIwEYWs8EyyKac6AUxJCfSRyGPHLQv
	pCL4hR5lGWt0alJU/dqvCb/3pxyEkMEWsxpZ45Q56OLWH5P1TbM8J3kx7Xl+ERswopbR+y1NxgJ
	F4GQkTEVmmvJsT81eSFJpC/spM++I7XOtnFbuPgrttYrDjw4CxstuI075SfL3kVLG2ULksOxMb1
	hgWgBwW45Yhpls0TYMyc6lXwUX4sl8HEjoHI0kG4ozz9JmF6KgIknFv83EvDAANYAXUfSQCbM+D
	kWkBw7AzCsEHtNziKcc4Oq4BHepfARcAdBRP358SCYrnJErAy3rOdo9+yThnOfPjzH9f4kJh5I3
	ljxbQLbKZg164wE/8EfyO6rzaAbKNkBozQlzpHG1az8BmQHh761ts/kFAHIJKSMJ/SyHRxYMg9I
	y3lA8mhlhsoJGjMTbfxgYjwPd5jJ+Jak61bfQU9olWBCNHKma9X6HLH70oBM1tovl7uts/S6Qsi
	hDflIWDJsF/W4skGnCrQZRicpTW87ptLW4XafVr/UFQkVD4MQ
X-Received: by 2002:a05:7300:10d:b0:386:96fb:28c with SMTP id 5a478bee46e88-38742d9b0dfmr8541466eec.18.1796479475803;
        Sat, 05 Dec 2026 06:04:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27548551eec.7.2026.12.05.06.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:04:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, 
 Keith Busch <kbusch@kernel.org>, Nicholas Carlini <nicholas@carlini.com>, 
 io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
References: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH 0/2] io_uring: fix compat sendmsg retry and SQE_MIXED
 fdinfo
Message-Id: <179647947496.12625.11332970918377565823.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:04:34 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sat, 05 Dec 2026 10:48:52 +0000, Hang Zhengyang wrote:
> Two unrelated fixes. Patch 1 makes a retried SENDMSG or SENDMSG_ZC with
> a control message work on a compat ring. Patch 2 makes the fdinfo SQ
> dump of an SQE_MIXED ring list every SQE and nothing past the tail.
> 
> Tested in an x86_64 KVM guest on io_uring-7.4: the 32-bit sendmsg tests
> and the fdinfo tests fail without the series and pass with it, and the
> liburing tests show no new failures. The patch 1 test also fails on
> 6.12.120 and 6.6.163.
> 
> [...]

Applied, thanks!

[1/2] io_uring/net: restore msg_controllen on compat sendmsg retry
      commit: eab4ad4e924e1d46de4c89e70d99f5b0c7cce590
[2/2] io_uring/fdinfo: don't skip the SQE after a 128-byte one
      commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8

Best regards,
-- 
Jens Axboe



