Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377112;
	b=VlG7X+jbz2qGt1enTjI4WGeHf9LMIW4i/4DcFUxjyO9Q3PM1HAOxcOKopNMgI4Uvbcnq
	 Hil8qmVyXOcndO7UySWiN45U7WSk4nn7LpvPLOGR54AjjLQRGeRuJojkG9XzxyWW3aUB5
	 4B2CSZUG2D592Q7iU1jrZOPzassKb42cN9H18mP7DgVtFaySelWRD1H640zNfLosIe8N6
	 r2W/bcSeuqPGnCjC9XPs+mS+dvY/c4XH4x3Gx+iHHP6pCzuICGvjun/LKtjVTpnkTh7YW
	 6bLLkQ+ymBeQhnmHoXj/BxvyvSg4HmjTTcBShCiT9PkRgfhRyA1J7Xv7jsGh0+n7yeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=PIh+W6qqsX9lUvKumJU1isJmnsL5hptEyCYLZ5cdX+Q=;
	b=bmI+CK8igbuLrmFbGYg8CXUU1Ob4I2UeLAFquxuJn0x9ejmPg0zwwH+ht9zCKVU1VV11
	 cWoj/E6kDsw7dPd4FCOtrZGl1yVUnuyw5HYLil8ahNKYGSA3T1MhSlBNteAuy55EKuNgK
	 u08RbYpoBJZ03DT+3AaWqKuF6Kd5bkNPzSWEZD3vU9QkDHitF4c3t/TJsZT2FnW3d2SPz
	 5XGEV9wV2tCxdG5x5BkFShWHFnqEn0z5Goa8REQlDfmYQRsQuwplcbDse8GFPcHUbWh1Y
	 igpd9t0BNU2IkOER/z50x+2NU/ydZ7tTlcN0MFQJ8cehDR77yfAtIsDiEyVWsCSsVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="rpaUS4I/";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C445C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C445C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rpaUS4I/
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so609514b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797377111; x=1797981911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIh+W6qqsX9lUvKumJU1isJmnsL5hptEyCYLZ5cdX+Q=;
        b=rpaUS4I/KKjw36okAyHMB6krHG6rkhReho/pDAgoki0dec0yqAvr5gWLDpArNCu3k2
         VV38pyE++ckGxd5iD5f1s4J5kr6lVUm28Y8/E+x7GtUpU5N/9TTQG6DlwKO/SToL/Ky8
         T7Hn3saKARki0jqyfomkaTY9Yw8ZXhAmqoc5/sp5kucm2jUxu26rx2ZuPqhI/rZAZx3D
         A7S0tHx4sikmDXADnbt2wOUp/JlcDMJi/EBFnF8/3byYJa2T7b06YtukEm9LecviyLd9
         8Y1VesLHCgVX/BHWwNb+HFJW23aW5X4DwJbk5Xaao1ggXPXd+dAO2e/CLG0V469K+05S
         94dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377111; x=1797981911;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIh+W6qqsX9lUvKumJU1isJmnsL5hptEyCYLZ5cdX+Q=;
        b=ItuxpaW0VgiLvzb5tVD45Xpq80BtXJ8jwrkDGzu2NgO9fV6m7O9in4wFdVjoxjCkKT
         PLZwdy3q00cFVhh9uVnaCR1vwFu7jOt60GgxW5FSZ97k93ma707ZXG2+jkD0qmb1aRHT
         YNP25UYbkVKEmam972IiMyyVoH6fbXK1pyLzL9jegJWhqhqTMxceKy50LFiC0MOMO5Ez
         AdilO3wE9+6z44APEmb2ehym9HrjctafNjeNNY27JFRKQYsbzul6PskmvmqfRCy4dQh5
         Mwbt/hav0R1GlrKxXnsnquvbRunh/nhPkeQ9TIWXXBYf6bbAlqLd+Iyt4tkgDNHq1a56
         Rp6A==
X-Forwarded-Encrypted: i=1; AL+hErEMP0HU1JzOgVxjFjYg/oCwGBxJze7qh73amyowYnnRvm7vmOAiCV1mV43kelKLM24Z5+UX6Ity5MxAJcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMNgthh9NFpTcBW9BJFD2CHDRmJKnTdSf2LVI0PvVJ3zQgMGso
	Yi5r6RfekmpKeieGjmS1cDGUHnKL3VNyuSjFAZVeo8Kz4Mur4B2i3Ko5L3bu765xmDI=
X-Gm-Gg: AZFdTZeNQnKcCUw6Vwu5Q9bCG5JWWqkG5BHGHNWt2fKiXLPhcyCqDbNsCH91NjOqDBq
	Ju7scGp+JY5fFxeDEVSwQEHZ9459zuHbBqhF0u2smIFwXPpo8LVOzByTVvjAX2HqM7SYgIwFLFw
	SNIlji80Z7zRwyE/U0kynfzmD9Q4XwCKgf79uP8NXxit4db5CkK903moNPf5+s2f0698nYzNQOh
	u4/YnrhmDTzi5qVxe73ErekIjTmAlCf4XaC5g6DKKcob5WprGIaO/HlcYaZmAzTXv6SNhP2RntA
	PJ6Z5l6JMDZL+kteGwm1JdBI6Ml1HsSRlRf7WqeRm50YSmkFRSVQnkAvJKdoqidsc1p1C9hDXq5
	BtixeJ6qgaQnVoCgkCju7ZZC/e3Wm1m2oet/TV3KSr9AUmVc1io/39iCYVLGsX/fjjU+FvQCmmU
	esHZgplEF0NxKD/rJp26NiCw7VyxeAGXwe8oWulEw4lgJCqQvD8JB7hrfIMriONiSxzUPMXWV+M
	pBsJskCX/wMmz3d+1/qTKhr0UlLFqMmdhC2bY7xv9Cgxb5hj3EN+R8orO7OBED7z6vDHILV26H8
	pAMr6opneGsdbXsHpbJPdqq6/6j9hIwMw5CC1vbUYpWGmdSEyvFZ2Fh5gmBD474hZe3KSyr1AAp
	6J3lTrfuvZJ2/Foly9i8PnfHy0+/b/liuQwsQrA40/tDAfC4L
X-Received: by 2002:a17:90b:1d0d:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b9461a727dmr800011a91.46.1797377111014;
        Tue, 15 Dec 2026 15:25:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm6220043a91.7.2026.12.15.15.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:25:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129224706.822216-1-csander@purestorage.com>
References: <20261129224706.822216-1-csander@purestorage.com>
Subject: Re: [PATCH] io_uring: only run task work once for
 SETUP_DEFER_TASKRUN
Message-Id: <179737711014.161376.1936653675102156167.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:25:10 -0700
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


On Sun, 29 Nov 2026 15:47:04 -0700, Caleb Sander Mateos wrote:
> An io_uring_enter() syscall on an IORING_SETUP_DEFER_TASKRUN ring with
> to_submit and IORING_ENTER_GETEVENTS set will execute up to
> max(IO_LOCAL_TW_DEFAULT_MAX, min_events) task work items while the
> uring_lock is held for io_submit_sqes(). This optimization was
> implemented in commit 44f87745d5f2 ("io_uring: optimise locking for
> local tw with submit_wait") to avoid acquiring the uring_lock mutex a
> second time for the task work. However, io_cqring_wait() is still called
> afterwards. It calls io_local_work_pending(), which loads the contended
> mpscq tail again. And if any task work has been queued concurrently (or
> is in the middle of the two-step mpscq push), io_run_local_work() is
> called, which takes the uring_lock again to execute the task work.
> 
> [...]

Applied, thanks!

[1/1] io_uring: only run task work once for SETUP_DEFER_TASKRUN
      commit: 36efebd418204f390bca76cc88147fb212014452

Best regards,
-- 
Jens Axboe



