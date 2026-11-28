Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890455;
	b=XuTIRU2Gna6H/NmPyCVrZW2FS0WRfJM/PNkw68dQGnKLyDmG6d11DKRvtNUYNEgdzuY2
	 NK8VZ3px6ywz/bkJ2WJBSoXd0HClUqgzEDc5owypSn5BM/cmItiQP0OvX4H0jzd0AjSO9
	 3GUi+n/61qD4BeS4bjnenxV7enaAOVqj3BFphnc+Fiprj8aLHSTmDN3Bxg9p7r2Ps9DjC
	 SwgLr20f9zOEnWz7meIvcy5cICSFC+OtI3NB3zRujPGemgmg3LiJ0vp4zUlFAQoo66vWy
	 IhAQlNyei1d7JXmxK1H9Kfc+O+U77mj37RHj8vDTU9iqTlR2+2AcGJqkl2mB+MmyJqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
	b=Oio6CX9vV/cfeW79+dvLwsHM+Uti/+YxlwH5hJHRB472hqPy2Z3itjjdedXMoJ3xkM3w
	 DwPlRI1y1QCh3fWfsVpB2iTWb5elQSFe4XPrUIBcYyw/+1D7c9djV/vaAu/qROB4THFu+
	 hhRnWrOVitwLx9S1wofhE1vsWE3xHiA/E79fCIwz+48g7rTl3LgJTNkzFKrBrdS/LBk5o
	 zLQYeCvXOpcDSPGXGUEEL6Q1ZqBxspV+i/3VxJkspvVdLvw7+4aMOce7/l8dP2EkqzBRh
	 820ufi9Y6kYzP1mzACVCmZLrg/noC/Mqc1FEQh9QwpxlZzGJmxj06AsKDgtprWbQKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="ozOfjG/o";
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC811606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC811606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ozOfjG/o
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da564d9f2so11669136d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890454; x=1796495254; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
        b=ozOfjG/oVHageniF79fHiekzDSL48Xo3vJKpTz5f4C62l0o3ucr9qXiKZnBV9th7z4
         2kye/y+2JfA3/Ab74y0itqD+6sG/eqDn8tcf+d/6/LopIwaVXMkJQ1cw4BV8sT6b3vOu
         UF6zcmwv8q+qL//50+kkJccT5ns9mdReIiSkY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890454; x=1796495254;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pH+IIUxEHtaoxheYVASImFgJqG0OeXX/M3zAE0ZQvac=;
        b=yDxaxF0NIndhaBxdawTa7//jh7C5qcn5WQRfZlw/cedyBo0s2liUvcFPEZequ7Exit
         6wglk20ExRIzaQhtYpUzEBRSFnVoGNzpw49FKqU7RboJC/jCV3E1QxywsrtN7IrjgRWd
         bWkNpmpxYZsfMYRcVAy+WVa7lNunBJhZbkOslRYNWJn5bzTA7d4V61MThZDLJf/ESTgB
         ikpTbwQ/kVyljEOo80vnnEkCrLONsgCodbx1YuCf5lEQ7qf8TcfnmOaE6MUpJj5HQ3hw
         fKX83NxqQNg5xABq5ZikF2EzqE2QBQVg2gvM1Njhd2I959QyWz+ezKbNRX9MWN4ICkLl
         6+sw==
X-Forwarded-Encrypted: i=1; AL+hErH2ZXbk3tKq2ppGfUo4xpzNWwpalGuxCJe6i/GLk3pTg8bxpPasZnv/ZRU+dT0dXTMvV292oBrkPWee94U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bwufb6bdOym9o+K1jzuwxjhGvtt6VeURnuyXU6fqP0xQGdybY
	SapBHp8StCEXZCirVeTIWydsAbXjChey3s/QLscQrULC7bmlWYM5QdHmWpneKY/c0KY=
X-Gm-Gg: AZFdTZcjzBn6ctwdf4YfLY9k511mhllU9ymWhhh5SqMTq+7WGa4svOB0mR5E3KGs7we
	yfHjUnrs9x8B+G7ZwxfPQMdEVZvcIx/dQlXgzP8ftQGhiVROMULW+7+eLyNCTMrVgJTQ7WD8523
	VanrAxxUPMa1RpdBSGBc42K6REVYQlyFZM0j/FtAzVZEYudmP/LIMeibntGEn1t1fQmLHoWE7jH
	bEmVUtofwJOGp7u4q5sDO6wvdDRMh8jlsVQMax2WuF4iJb0QuKG7EHPI/E1MronZWC3zo3F/FIH
	qg+s3+Oa/ACady/B6NDsE3MCIfKKll+NDyrEDy6ptmOC3O8K7qku3lOdZP7VZQCmmpQ/ZsnikhB
	5CpN2pmOT6uLve0kaxq5qRJsTK7royB734Wm07wSP/bZHHqMGj/TI82aTDMzC1uey7RH1s7G0Mf
	NmoGwBgOn6jqPJnCIHZk0b5MrVrFaDKVeMR+JMMqIKsWoDywtlS5gLCM/lSL+Q6gG7MkbiHMQfd
	/szHyVL0ds71CXzei6+p6p45zAfX6jafxMohufyTjISi7wBnYiPonp6mxXnGIn4oEnY10FJr9Ps
	EhgraHKC1sYaZUgL4O7UX/Tjx16tS2+oAr/D4edpcUooS4LAgk8T8QkuF/JaaCceiYFCb/pv4ag
	4j/ydJ12ieNHn5hlOFdSl7QUwhIRNFAmVDOO6/v3LqGsoyABXZIfg3i1jY71a1u0U20tZrLhTlY
	w943LTevbS4g8IPcJx850cVJBbDsGIS0wUl9PVeb8Lzlejf7vig93jIJa6pOP40Xgue0nu+hLRP
	/41GIPT1MBOvxgorFo65ZA=
X-Received: by 2002:a05:690e:d4a:b0:677:bf19:f062 with SMTP id 956f58d0204a3-67df4455068mr11255646d50.71.1795890453916;
        Sat, 28 Nov 2026 10:27:33 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm13153091d50.0.2026.11.28.10.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:33 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:32 -0800
Message-ID: <4015fa169046f1ac59bf3d8b0218a2c2e6c7ed22.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/7] kho: Reclaim the metadata page left reserved after
 kexec
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

After a KHO kexec, the new kernel keeps the page holding the previous
kernel's kexec metadata reserved for as long as it runs. It only needs
the page once, since kho_in_kexec_metadata() copies the previous release
and the kexec count out of it at boot, and nothing reads it again.

Free it with kho_restore_free() once copying is complete.

Tested-by: Breno Leitao <leitao@debian.org>
Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kexec_handover.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 38e65d210cb9..233c126f6352 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1814,6 +1814,8 @@ static void __init kho_in_kexec_metadata(void)
 
 	pr_info("exec from: %s (count %u)\n",
 		kho_in.previous_release, kho_in.kexec_count);
+
+	kho_restore_free(metadata);
 }
 
 /*
-- 
2.56.1

