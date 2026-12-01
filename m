Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093676;
	b=SME8M8QEdB0dXls2+PVzjMFDygIw7IjGWR0aUxshmYsRn58V4dFfZgpDGBMN5rfzpn9g
	 7wQ8Q8oa2U+FGGEDOohN7tEcy9sXQxUF7drFq5oMJOSHMrLdDTdApzvwgQKlOP8BBWeQ9
	 WAstGTMIaj4j9dpCrenwsp0qlGGcUckpzeRnLF4ypjiXLJdugdWYlvgKoth3ANqgmsQ8G
	 5L84jdDMqKpLg/zC1yVJZNJnyAmrZahN+DSRSj9FeV8KM4nXjtAOS9n/WgkjPiLn28mBN
	 e3hZXgJWMM4mKrhfwo6oZ3h3k9ODUR09q4/uRehHxz3wvte5gcVAuJtydQQgKaekY7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
	b=T6gt/yLoFohmVqGr3v65gYEFl7myKDxQJGnjAl7VKNB9SU4EmS8N3Ti5FM9vv3o8GRxt
	 JOLNkZT8Y1Q3DVQq5MsdQ5XtXBpQxl8Ad67lUWP7pOHvWqlszoFQ3bZQ3fhk8QayVUdKH
	 Fzqwwji7aVdWrYVoMcPZ1skA5OzA4oBUfzgAUzdkLqY1/mkrDrEwDBzdbx1The11wK9/T
	 U6QuQzaMjbGfmMjoRBa125v6cl0yuMPADzDmTsWtSAzq0uWIOYWPNidpYKK0yHZRa6ybm
	 Sqzun2P4J4l/vNr7ytKgnqrCeqZg/rS0N2/Sj42HqvOw6I8kRNEj2+PF/2y3q6usOOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i5/XZMNM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69550606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69550606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i5/XZMNM
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so375741cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:54:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796093675; cv=none;
        d=google.com; s=arc-20260327;
        b=hEqBGe2OvYPu3OsJfdyoC3+GzB/JLoinVAal5PCoDXEO21xxGEBGZrDV4Vo2TtPXXN
         hbFuwXQEse7AplXWUmMUIifIs0H5OjLtYyFI83tvxRw2qSFLqq7Ct1xe3s8fim/j4VZF
         xkr4FTwAcklaQPd74AnBfD5mM2v86de+M8e30evN6vPRcP2IG0wymYyBTX8DQ0mNVgVa
         5IEzPDcChmW9zmnd+s/8kE2ihwARdzLzO8nfRu5JjM+7ZYE0itIoOIu/CCTAFKwJQAe3
         C12O/r8MgQ1vXCl3Tkqw85G5GAuHQJx/odtp8bIWXnykN9eVL6q4gMcK7CK3tiJN9sRx
         LpYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        fh=8yIxGFFfD4IiGIkdxC9+xAxpW+IssuOXTXNKMf/Tq4c=;
        b=Wvb4/8DDaWrm9WOI38SRmXg8ZmSuazAQgj4XDkMvxICXyFGKovvMpYqkMEqDMLhk2j
         hdWd0FS/8+EANBJ5Lp0ba/2jiGrMivDHAjfUne29NZ1pgjt8iBQeJ3z6AWWs3YQWXxWz
         mix2iLPF3au6xFpWS4jlw2ytRyOle6iQdGSk6mjQ+QyqO1zo3PGQHttLLtth/s6ri2pd
         Vvon49xEYIlqQFdlS6mkFpk1CYzBXbiyoSObkEf7NfRDf8GKkaIh9zqQXaJgsLUk5OiI
         2Thivb2xifll4B9OgKslPBGnwT/KAeS7LMiQHXPplE/3qrZKt22cHAF7/HZduwCDuEpi
         XqCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796093675; x=1796698475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        b=i5/XZMNM3xFLjIB/UcMF3Eu4Ljy5kzbVL71BzI8MW8mMP2d48LHbxCFefrYd0ztE/6
         scCmMS3dx2TN9FugpYX/7mYTWxmLhjxLQC3KwlkJTkflr3Iww5yMpfzGUVq4URu9NTdY
         4RyXwe0n0lt/ygsrrKykONFpwmKtOyS/5x2A8sXvq/a31/Q2H9QrBATcLx0+7mJYMsgo
         AYM7itKSIcu9ynawn1RuAGsF4E7x1sKwLeZuvVC2nePbiU5wfProeY+alMXW50VbZ1kz
         0XYfkqCKBUj65D49lUjng5qfwhQaD9tTvL9VCxLFf5SYqjS9G7mDV/eTPvFVwB+ULCq/
         ISvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093675; x=1796698475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEvNd1tPyXup4QIFbqBb069hszfe1Qxj8M7Cd7YAGrw=;
        b=Eggk6tYHqgY7wE8Xkavd20Y92n6beHR8meKlerJ2WT6yBOpFqU3SS8vvRnnOLqR5QA
         35XOYr6mDQLy9S7vkXFGZy1XayjKwfcnJhf5OfkvoIA9dIVwDdiEh2CvLZNa9iCP3Uql
         02Wo73SAoUU7bXaqMWa3sorsnve+7UIPly57kv9ou7aMRXNENeWPoEndNchgeoGRNyad
         CberClUdkeyj/BZBuaoY8h1bC0i9SfrfzaNNvXVL3megL2TQZYchpK7MNCt2u8G5aBvp
         5HAlJ2zcSXvqiBeppzLqfyrURYdk0+fG5jr8CRVvUmYDSrNx7cELbTZnKgfjgcbn+fGb
         oMCA==
X-Forwarded-Encrypted: i=1; AL+hErH2qGeURIv1FNLTM+cLd09Gej+bqDWC2h+ESJfTN1Z6XdbDi1ZEDMyXzzxQUN4iE5263TiK+rQ5PgJS2vk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wY4H1gPkSUCQzSJAPplDSgbz57Gb3xAR1T0+CFAF3Wx91LKXB
	hZTnwDtX5ngYGmK1fZODy5aFtw9SYlMoVgepQJBOido5UJqWRK4v7x4PtDkvno9FrIe2b5tou1n
	IcyBr+L5LK4SU11eDdzLNXyuaL46cawztQU8ih9v7
X-Gm-Gg: AZFdTZeGFEwjyXL7Ca7kXvRp8Zj2bUa+leHIFTtTuVt/lcTs+0z6qmASwkVS1X7ekU8
	QKHlFEj0RyyCh6a2mKOvHp1KhOQKySWj3YVkZphOMNA2bnm+NV+zJ9cddJb8vvjVAi5R80d2iue
	0reqZP8vRgI5M+0ymZHaFQWruyNCH1jAB+AxpXJlg8+H/l7CqGSfTL0sgJycer5GX3O4vt1i9rF
	sPGUu/aPBkmgX+23eKPgrWmCJU3W+lov7TY9VW4nOAbsxTufrXgCwEhf19yZGaqJiXfrpeOtNrb
	QHjEGqK9xuMWPmSrH9AgLb0yFBsC+1tFVILO4u6ztb47ysRkvv5YOY95ZdIo1wjCqnv7pyQvyGz
	0IG6iRpY/eEwE4wsg47eSkPvp2l+YKtDOgAs=
X-Received: by 2002:a05:622a:4d0a:b0:534:b7b2:634f with SMTP id
 d75a77b69052e-55d890114a7mr81502931cf.8.1796093674798; Mon, 30 Nov 2026
 18:54:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103141226.28507-1-sashal@kernel.org>
In-Reply-To: <20261103141226.28507-1-sashal@kernel.org>
From: Andrei Vagin <avagin@google.com>
Date: Mon, 30 Nov 2026 18:54:22 -0800
X-Gm-Features: Aa3M54rf296CiADTp4Usch7sD1gG0-hxjN1qYnWVmpUvs2bTk3hIMIv1XJE8Pk4
Message-ID: <CAEWA0a5W0taFKURfgE74NCP_h1djDqKYccEHOWRgU0ns7Yk2ow@mail.gmail.com>
Subject: Re: [PATCH] selftests/timens: print and parse time_t as long long
To: Sasha Levin <sashal@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
	Nathan Chancellor <nathan@kernel.org>, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 3, 2026 at 6:12=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> Several timens tests pass time_t values to printf-style functions with
> %ld or %lu, exec.c reads one with sscanf("%ld"), and exec.c and
> vfork_exec.c take the absolute value of a time_t difference with
> labs(). On 32-bit architectures where the C library uses a 64-bit
> time_t, such as armhf in Debian 13, time_t is a long long and every
> timens test fails to build with -Werror:
>
>   timens.h:72:48: error: format '%ld' expects argument of type 'long int'=
, but argument 5 has type 'time_t' {aka 'long long int'} [-Werror=3Dformat=
=3D]
>
> Clang also rejects the labs() calls with -Wabsolute-value.
>
> Cast the values to long long and print them with %lld, parse the exec
> argument into a long long, and use llabs() as timer.c and timerfd.c
> already do.
>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Acked-by: Andrei Vagin <avagin@google.com>

Thanks,
Andrei
