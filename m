Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128161;
	b=IPmvTWuN3KZ3SQco8gwZ3zfNJqYIXjdPiAj49oUCxINFTKhG6z8FPlZXAj1c5gFpkahk
	 XpJvNUeDPgN14MqQW6apVD2kvdbR3HAoEjb6lanBN0VYxhXJd2YtbRaKVc5eq4UDkKm7k
	 hDzS24ilgMs7S2htI22htbRHKMOrzmb0ql4bJIzUWH2v72SWD5QZoDl40ZvR5lJkirM/I
	 mMME8uYRQP7FZ0P8wdR8WnMoiSq++npx64zzX06Yupc7nokEYMkWLEJgIvTl8pOav6Sga
	 wMdoiIl9zSy16AKFhvksNLCkD1HgzlfgCCNb2jtxxwlZoCeKAIBvVTAavwmvoAO+uNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/+W3PfCNk1JnXGbrDelvVb9Y0+BYEf0fwdLFnLjYCSc=;
	b=M9jDdgLJcWQ6nzUIkUtlerKHVy6IoQfsogQjZkxTGy1LYLOtZ4tSmtalH+9TB4pB/dY1
	 j8GEYx4iLgdXit8R0o5Nl3W+wd0asA2gqY39zhxxYa6ETvBm4V0+Mt6poROWaaPOIrwfe
	 0wmoOUtTjqxszcqFjUpBAlzZjHm3Xuf+vnEmdB9Rhf3rDCwH+ebvF2vXTZ4+FugB1qlsy
	 L+na42EI5o/BsjOSWF+N68vdMvdGUfO09Lq0qn5PmguVHYp2KfPGnnRyL3g2ca8wTxN3Z
	 /6aJEnj4JZD0bVUwKyBvZx/jLKzsbE5BtDZHnIy9+6ohjZYGSIwZS5wd2ZfCoDdcpXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Phh/RBJA";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E58606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Phh/RBJA
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3432180eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797128160; x=1797732960; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+W3PfCNk1JnXGbrDelvVb9Y0+BYEf0fwdLFnLjYCSc=;
        b=Phh/RBJA5XqSnB5Pke9+gQ3iVWovWjqb4AXHMz4j3sEEaknxJq6coPdptZ/SKeE34j
         o6K5U42ia0/Q9xMREV8tPsUxyAFoJEbUm2rbsDbBcX7wKi4AaFkVWt7qUIgCXFGtlEpg
         CuB+AH9MW/+JUwPjQwMoK3+BYlxEuG9xBunGHBFt+mvBgphWgWIYfKP5t9Xs43QaCZU3
         6n9RswRrySy5Xp8fQtpS7sQK09z+FAa1qOMNL5svQu1LvJo8Lzp7ylyep/CS4w2JlLDe
         oAeKeAqVvlg+c8NO1DL91S/Ze/WL74Th3x6EzARpo9iI+iavTdHZZ6TpE5CvtNr5spVz
         ed1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128160; x=1797732960;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/+W3PfCNk1JnXGbrDelvVb9Y0+BYEf0fwdLFnLjYCSc=;
        b=Dcl5JktB0HH5i6myBKJFXA6fpfPgtGv0Lu5Crxmem0Fu2zBkC//K4snvC35UaqA4Jz
         5/0sJ85RJBPBLw9cSUdihfVYm8d+82nRqTysV/jWeo+Sko1DfuM90w9aVRMaqIDBrkLb
         GxyAvyEGg6B/6mgerwfpVofCjgisdw2Xrn7M4c0Afoy7VGSm6B4bQ2oAE1mAah8sNU/E
         auQxEQuRAAH1L5sEpDbWuD7qrKlA7joYgF47gg91m+2KLhVLNVk6d57Ie4PRJu+53ZK5
         TCYutE2KA2JrFdDSHCNjef7rAxxIUX8hWa1mCRQe1uLjN3tcEOdVDpDDo8NeaxBkhKYf
         0ReQ==
X-Forwarded-Encrypted: i=1; AL+hErHKrVqA1jNC+bb6yvKwfD5AivthUtBNdI3+pJwPJE80K0qkCPmR0ThG31BwGTd6KiIxtjssaTUF05uxpW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc0jlkcaNk6PMWAzvZpfROdA3NHkoka2H5/p+HUR2iSba2yY2n
	LA5W47HhIyA/gUfSOIjzbIu1Z8UqTj1VS49qIiotMiMdRmkUBCmCHSM2PRpwMmi+vUhP/8VwBPZ
	NPGq95toHdhrxKyTSAwcTnPElJmHipw==
X-Received: from dybow9.prod.google.com ([2002:a05:7300:ec09:b0:386:d33:70e9])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:80c7:b0:387:2fe5:907b with SMTP id 5a478bee46e88-389f6411f3dmr3768264eec.21.1797128160156;
 Sat, 12 Dec 2026 18:16:00 -0800 (PST)
Date: Sun, 13 Dec 2026 02:15:58 +0000
In-Reply-To: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213021558.3413924-1-samagazaryan@google.com>
Subject: Re: [PATCH 0/4] i3c: fix IBI slot/workqueue locking, Runtime PM
 balance, and unregister races
From: Sam Agazaryan <samagazaryan@google.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Boris Brezillon <bbrezillon@kernel.org>, 
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Jeremy Kerr <jk@codeconstruct.com.au>, 
	Matt Johnston <matt@codeconstruct.com.au>, Bart Van Assche <bvanassche@acm.org>, 
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Felix,

Just a heads-up that parts of patches 1/4 and 3/4 overlap with an IBI
teardown series I currently have in review (v2 [1]):

- Patch 3/4 of my series keeps the generic IBI slot pool alive until
  its last in-use slot returns (avoiding a second slot pool and payload
  copy) and has a Reviewed-by from Frank.
- Patch 4/4 preserves olddev->ibi and its ordered workqueue across
  duplicate-PID DAA re-add.

Your series also tackles separate issues mine leaves out: Runtime PM
refcount balance (2/4), draining IBI workqueues outside bus.lock and
ibi_lock on disable/free (3/4), and unregister serialization (4/4).

Flagging this early so we and the maintainers can coordinate sequencing
instead of duplicating review.

Thanks,
Sam

[1] https://lore.kernel.org/all/20261205065552.2594113-1-samagazaryan@google.com/
