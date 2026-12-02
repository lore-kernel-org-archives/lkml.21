Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796239350;
	b=HSdgOI7ImZLkMkqrtjJLTWDUtHm1A9CIRivekVc3HMJW/ZJ/0lQdV45JBLc2cEcjc2RD
	 yaCce+uVpKko2z0Mp2t/4883r4P56aQSWZiGGqFBbuR2DNPM7uIxwS5MSACvdoDGKfxbh
	 uYftI7WCKwbjfZu+TDRKzt3/tWnttBw0eEh7CoNDfFaouExz6mz1kCc5i+gEqYgzrw4NM
	 6JBWAzrXJUs6+AhSskXvLSu3vv5AAnvZF2KxwDuLSrKvpUPRb4ZoSCc0/XFwnNTdIWGE6
	 YGsS4Y9dkKsS04p5BHVyWdl9L+NJ1PwgyTPVMtP/09QMCFiSDmzOwZRSDAcUw6yPxoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kWAfI+5KpODGWIdSWItNMWY3cttcBMmrzjVwwFRTwiM=;
	b=Sib+obStq3mE7p1gT3Y5HiCliWRLSZPXlTdrWmbiKGyZ+ap5C7daKh4ZMBvOahg4a96K
	 2mPAVvGO3q4kvy5GNLkaYgivScq0PnFlDOCSEh2BJiK57gkxDOts/bKjV4+0qAORNpBQy
	 709O48H+LpixRf7GYVegzeSdY7IcCesQwkW1o4q7RM3RQPFEoGi9YVoM0wYVR8ka0kxVD
	 F7331cl6d6oohrzngRPFRtB248WHchYCOEcrbVQemO6W5EYAuLrrqsa445ZKEVjXd+zwK
	 hvN5RNoNIDqzE4lwfUnOcppNuQ7cjJIg14Na0rkkxfSXcd3+b0Iyz45wAwa8wxedSRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="aS/xnkH6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFB6606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAFB6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aS/xnkH6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9527813f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:22:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239348; cv=none;
        d=google.com; s=arc-20260327;
        b=Bk4WyCQ26Ld04Ie6iElX8gyG+i2ByBNnh8BZRXnVsaqzjKCQkCaUssazAhki0NG4iX
         KUhfg5wJYmqmYMxVZlko2IoPvZ8OVwQI8Dx04LIM0KlRm26UP0yR7azkiy+jYQNIw52w
         BHxUZrvmNFK/wrL7J+O4FgfoHuB2gKrrDOfuwjCNZD9tqcmmToz14YK5f2oWwyDzrnqy
         s2ODIrJoA/hHq0fV9Q1czR5O27UgP935L6g9Dt8Q0sQLdiYSkeJesDtyqq9db0IWrhVV
         2ypqRpV7xxihZYYO4aGbHwuM8DujmkYzCDDLQfOrcxw+//mxYdDytPA98S373IzVAJyB
         uw6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kWAfI+5KpODGWIdSWItNMWY3cttcBMmrzjVwwFRTwiM=;
        fh=0tzn+mPq8TCvwCJ5Mr8TqhGmp3xsN7fUcil09GfFVIk=;
        b=Kj1HJh52iqApx1WvpJ4h801G7LkFYd9g3s0d+QRWznzyIKiYc+veXnbHyor0quAYYw
         /t8LLa92Obx+lhiJQw9qZ+i0ddS2FSWOosIE3tvgaLrXVkBwN6ug5ELOVONpbv60JZCH
         tHXAW5RRouAL8QdVnYZmrt4SlMr6TDD2oLXjog/LZVGLWgG1Ismv1wKhN1V7m0h1qhqy
         6SgeXECcLycokUKtwweF4/hWahH/waZYY9oLQ1Xw5hTCvPgb0y3bv4eH4R9aWBku1RU/
         SckUFkxh87zcynlOiJ5GOOv5M/c1x2hnGOdSXI/xXJ1GCILXikOlOtpqgYFoByMT1CKr
         IkYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239348; x=1796844148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kWAfI+5KpODGWIdSWItNMWY3cttcBMmrzjVwwFRTwiM=;
        b=aS/xnkH6Hv2V32pwSNkfNB33jqbXc6o1fdn2SkZ9kgMyWebV36J+A6NxPXjoDTP4eH
         BmgRjNQUOaOI53gBWzY/Yh7ydI7/6dXST8MojgHdqsNMD3GQhQ2DNAmrXr9tTAOcrXtG
         vXRliNTEXP411/Krx2kZk03JkJhWAa6hk6snW/mfNyw8iw7TFvsC3iJHjGNzsG8hnCfe
         yIfD1gL4JJ61ERHj4xZ54+fI2FF8QiSRT+uWEr/bCMbgk4+Fl+uzzhuHbo9sDo0Pz4Cj
         kOMfH+Zfh3j+OsdF6YLJhE37cY0FSrAkTlf5iFYmWSy1a+Bx8ymzwFcfCCD8l7upxyZu
         R3uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239348; x=1796844148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kWAfI+5KpODGWIdSWItNMWY3cttcBMmrzjVwwFRTwiM=;
        b=suzzH+kaRnCyOzrvzmi+to5kTvhbXcho3jjP4z3XiBxf69acDZydfZ8j8acq5lXAXR
         6LFpWQRIn+8pw95CEJQa/NKjQiBiJG6hDmZQXh5mr1C7zlAE9+LtuSKdT5jwZW1cDck2
         Ks7rz8ndPwCjrGKnweCFreqZ7P+wxz7mmAJLHSNfXmmyDDLRJFrlH6fXrYIv94arqFVd
         7nTC3HxbJg9fjZGHSMXQ1yENETI2Ck2mxmlTjyG7YMo6x2emeXVfV7y2oY3vzohbCW9P
         2ueoUR6UOALrLCZpL6rYOgjUv0128cu5Qp3N35O7aDGXdP20f1t3m0dBEEdgngRceUwv
         piaQ==
X-Forwarded-Encrypted: i=1; AL+hErGRDWYtNMpRNGv7vj9pZ1YCq9P+eujPhmg3YpTrJO6+bT4A87SKsU77g6pK5uC6meJHEsYgZd+5eIqIypM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zi1WMH3422I19Izp+c60SzbHWN3yC8MbeVbBIsMvA7I4933aQ
	IIEI9Lmt5A1sDQ2ciB94TfhFk74KALkwSG/fdAAZgjrJ4wm6ea7RURwnwYfYpmuTzEXL4kjAaZW
	g4TsEViplMUkjIMuFDNz2+BctLcYUPJuBGltVfss=
X-Gm-Gg: AZFdTZc48xy35bqJXvav3YZsahl2ByLUIuoXmDjQ07RnIkRuHYxbmqE64zBsowhWC3F
	cClgJNARvGYEWCOLGhilJFRnBHYYLdoaMfrM21su4gYlEOXShfyhHl5otQkbEz3Ltq62SVD4R2i
	KgIAdVpzUzTVZlaYZQnmSz+QsRwvguc4/gRQlxKzKanj+45q8CY5pKEZJTv33bYED/poDVgdzbz
	UlT78ZfosD2o/VjnktWSya6RoRjwAicWiUnAou0mYT0PjoSIOhTtKNQmYo+37hcy/haGhQQRqL6
	mwiXx1uzyhsT7N/shOa7Gs1480/bqpBrheMU0WJP/KAItY+ns+qyhQhvnWuroJqaDwUCi0U+trv
	hgrSh6PyzS1sIjp37++z0IRm9jjVW+PK0SlbmY3T3gui9hpTZmfEiI5uyT5H5EaIdyoNNzaJodJ
	legc+6f35ruTc9xYfLJ+gnsQtXfvSN/2y2UT93c2bbuF8G0z4Ks7t41jVqomiRBJNsGVixh475P
	u6/1XOFgfSJcYPWjqlMHq3BSsFd2NQ3CwI+n0Kv0JWURFi6xDRNWhE=
X-Received: by 2002:a05:6000:2088:b0:4ce:31be:15d with SMTP id
 ffacd0b85a97d-4ce31be0e38mr2642823f8f.11.1796239347732; Wed, 02 Dec 2026
 11:22:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <20261201061304.2825419-9-wusamuel@google.com>
In-Reply-To: <20261201061304.2825419-9-wusamuel@google.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 11:22:16 -0800
X-Gm-Features: Aa3M54qy4qq_JRKqBQpBSKDttXVYTH6m5CCZmRn1Lvfr1302PorT0TjtW_2ftc4
Message-ID: <CANDhNCoGHrVJrURRPv4A-4v6PDU3UrQ+M=xPH3_UusN_x75jsw@mail.gmail.com>
Subject: Re: [PATCH 3/4] alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
To: Samuel Wu <wusamuel@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:13=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
>
> The imminent alarm check is in the device suspend stage, which occurs aft=
er
> freezing tasks, preparing devices, and suspend devices. For a suspend
> attempt aborted by an imminent alarm, the kernel goes through a relativel=
y
> expensive operation of processing several suspend stages and then unwindi=
ng
> those same operations.
>
> Register a PM notifier to check for imminent alarm earlier in the suspend
> sequence, at the PM_SUSPEND_PREPARE stage of suspend. This earlier immine=
nt
> alarm check reduces redundant work such as freeze, prepare, and thaw.
>
> This significantly drops imminent-alarm suspend abort time:
> - ~220 ms to ~20 ms on Pixel 9 (v7.3)
> - ~90 ms to ~0.1 ms on Pixel Watch (v6.12)
>
> Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
> Signed-off-by: Samuel Wu <wusamuel@google.com>

I know this issue has been lingering for a long time, so thanks for revivin=
g it!

Acked-by: John Stultz <jstultz@google.com>

thanks
-john
