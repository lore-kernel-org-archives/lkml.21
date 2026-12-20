Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802882;
	b=021GM8p0hwTyJRmW9vi1W6ELWDLat9xb1ePeCPmypIqMCBiISkOMU4S94w6yqq+SXLZx
	 rCamP5rUNaHrh1vtxN9QJADn2UHjQvNcAthThbCPMMyyYIc8lWbMp8iVrBlT9AVpfxMwr
	 Fh6r6kMGzZPPHPhf1TnfV6AhdtgJc6hTXLpYlfKNF/EkmrSxzuoAbhPg0ljzqVQI2r1U2
	 MXuyF4j1Vn+JvvkbRkJk972Q4efxsb079z+e7f/dLKefdEPkbQRqSU5LU97lEvnxTG3aR
	 3WHbo4eihpKsUYkNChYGJlk8XRyal2PFhY1SFK8Q9Ot1W0h7nEHeBSygyIhG3YqtDJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
	b=O0dTjQ9f4NJ+BVt2eKg+CGyjaOI1MJavyfS5dr/3+mHB5iZVTzSv8AU5WOR7Rdimc38T
	 bmA2sfrumM1SxHQuSRH1Yiyp1KJmEMATaCYVpXMCgM6PzRIhW7JM3c0mlAn77H/TsBVyH
	 V4cMLRM2d/gE3T6Ihy23pJ3XVwMIPz6BjcC/YOchqeya1oUeBuMSlELuF5JtuK6ig4nDE
	 J0HyueDGbFk6zYfoEF733a1tLnhkp0MDbEKUCiiJ1lRnU1kr+wjOVqGtJLOZN1DF9w/Od
	 E7cn1jwBodGbr3LssqlCC3rmiK+aOwJi7Ls1FLJVUDuR/6p8KP2+DCX4cn1lWT8NILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=seCsL8ei;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7923606A680
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7923606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=seCsL8ei
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so438886f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802880; x=1798407680; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=seCsL8eidlTnPIo+/KKbzFvgSfZQhshhWhHNAUwhp98ID5LMlqX79VwNdVElPjEyQl
         AEce+Vk94/LGf4abvHZ1bvAEkWLU4VVB3e8HIs+9AZ0o1TlpkaGRYDx2se2phuJxJTxV
         sZKlIkxptsmv33vcf5t7CHMBN5P+HqyJMa78g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802880; x=1798407680;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIbWpSLR4ep4fRwypC45aq/azBvOhoMeK2Dthjo3ios=;
        b=MhW9EFz3oBun3pqPEOYD4zwY9jV84zLoxPE7uDk3E1TQ4uMv6k7wf5aRDSE6B1CXmg
         5DWvLAP0KHUFzHDUWyMj7L6oC8Hf/xTXtzJPRiFz+31Fy6ImH1ceqRLjTmK55culv9e2
         H3e9xg5SmBIWjqcZ/w+t4729jOkOkmx2K1odcfx6/umAfE9DNJJZkAQjtc2GSaBZifMK
         RjOc1S0IlDaZqeKjdK8ZOfVq+97+4mKvvJR2CGU9Iqi4F9TmUVC03beuCrqu1pVlvKfv
         V/1Tr8cHLLKggUbAZ+D84H9j8znRtrWcBgFH2VLcrWmMF0pzGlJfgElnmdT/tK0QCP3J
         ROLw==
X-Forwarded-Encrypted: i=1; AL+hErEqIvudhmSYbfM1t5PsjEKxGPDFE/4qBDhM2yQXLmsxOlIRst+cjgFjpkHxclmD/chy1oAAHM9qTjaE3H4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXkRtG5FZfk2D9mUjd5zhIFVkTC6CbH6zbnKCNRT4DfQvvNFw9
	8zm5pWtui8p/mIXFH+WHcBn0FzrY61YNuEiOY3lwmMmOVWYao9/nr9G/xKpTBKg5gJI=
X-Gm-Gg: AZFdTZcJfB9rJd8hUOz0oZKqEax3i4oKLHyW05Yl7X3JWSoa6px1aD4YQmqbjslck8s
	gSdtusFUtzATBkdF8xyS/O/s9PAj7OK8PHQUjI9L92JI+2W1lrf9wVJYJV7CdCbQN0FrEqIdpUu
	xqsIZCnUOlycNQwb44wrYRGow5qxWKCEYkNc2HtumuRkH/mRKeDznluCUrpuQiY8MkdXtVyu7Cl
	/11FH/i89KvyzvjgVjfi2hBHARI7lMZQSEhSOeq0uIA70mhmNTVJepAv39nKNLyxWPYpR3Z45hr
	gCLXGKuGW86HKne+oCvkECIjXlIyxoXKtU4Sl/akvZUZU91iqPenElAXdenrmX3ULcFobwPheGG
	7GcMOrCTRA2l2M7ECUBI6qoSogdSU5At8KenUQhqqDPRVYKS1fIRkoz+6He2UhHUZgx8jRc5esx
	PZdrLxNd9iRJtwP19pGcijuVR9jEhKVP6HcyYqxVnF8JMjBnbZf4l9PBZb63zZ8CNjEcY+Gh+5g
	dPGKDlUBGK8h40NM+sf4mkrqooiP3p/e+x5PxF7D60Qz16MkHSZPwI1BLN2oYyNS5EDQ3jqLfJl
	9+sss48Xgtv1idePJzhpyTFHUEcX3MeUiJxNZYQPyeyv+9kfzMrwgpRXLCyj3NDLuR/sBQ7I2Im
	d+gVavXPiO6qZCsYH+ne9qHyJ2F9xZAIUze7QefFDRRtzy084SYB7H/umclB9fJp7GiVinLkP63
	hLAlYLpFH7mCkLGtCQd9IgPAMdiD/goTKs7xx0cy9XljJTYcdj3d1gvxWEtX9PBZZwVyo6j8fdf
	PNWP6n0Aw4wSWhBI9u/z+PGqDLNPw5W2bnhIKpFW5Q=
X-Received: by 2002:a05:6000:1842:b0:4e4:4cac:421e with SMTP id ffacd0b85a97d-4eef7293e85mr8905828f8f.46.1797802880201;
        Sun, 20 Dec 2026 13:41:20 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm4709020f8f.37.2026.12.20.13.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:18 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:16 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 1/8] kho: reclaim the metadata page left reserved after
 kexec
Message-ID: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..22e4d11052cc 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1

