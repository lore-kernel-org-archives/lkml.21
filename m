Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795928516;
	b=3QM9I91l/xxS9qf99iDR/fThkP0mtEVHkJbE0QNZudAcZPzRoxtR7Bt7D/KlDOsfy9Xk
	 8Z2o0hhtLQdcx+fjPFVEEwgVOllYXn1LjiZj4yI88eC9HK7WF0Cr287hBokAgp3s3icxH
	 m4F0WR1CaRKaRtQ5cuN1cqGzQuqLaSr63k3xXagk4jswL/XQ8viW52b7hy7WiA6QymfYU
	 V23kp+DCHZzTE+wpzoJpIiuHcmbJbBJpDNlw/sj7uGa+m+Qz0WVaGq7P48nCMs5c1yEXT
	 uEpOp/SOxM+U3HdKDdHGgTRphqFJ/6ExEP3NHNHKekTVemBdOVMFt7yW7taBlQk1c6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795928516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=;
	b=VkiGfadNkqn+WlBocWIM18p6noR3oltYfPKrBs0N7bkHj1mzjVqxvHjA8j2Ncn/ozFTA
	 1XYO+PXAsVfeCj1Qb1QJ7LbtGBb1MX7HI1a6a2ieICmnDNXYkt97dwiuxg7ufg/NWQuo7
	 NYcVgbwF6FYQYw1VMsy0m56rdkWLCBlQD1ZWqUzHcC3T7lDLP+y9U1oJ6V84MFAwEz6Xg
	 nUHimdspctlaIasbyrju/sEW93XSSflbXGUgveFixtiHwY1sCNrv0vUMnlF9o1TA5AjmI
	 OZ1VGRHNkme6AEriXH3BtKwpY4uCWTK/zYtvXpdUMvhdcxZCLozCRmg5Wwa/8pIdu6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZxOKeE6c;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CBAD606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CBAD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZxOKeE6c
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67dc7eb1442so10064549d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795928515; x=1796533315; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=;
        b=ZxOKeE6c9lPYuZXR1YH9jiN5das+6iybN2JrwclI010VRja50rif2y3z453/8nblp4
         dPmZkdbOv2T3v1DIGjiIdYdlI+nkzzx95FKZp/5MMJdsrbEnIsGNHHhvR22phW04rncp
         UzGe5s0UfyJrOJUujfFe9DWgCk4JiBIFZxicQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795928515; x=1796533315;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DJw89Rfnixrp9PF2ps5+PfuwZCEhwutee71X/Jvp99s=;
        b=aT2mek+/1VWV4+hiJx6+X9lX4WuOJFaez1aDIXOQAMPsGiyON3l28cMPThAv3SXZdJ
         EKPK6mUCuAen3BwAPLMvDydcJO2c0QtNY4uPMyCKkFny6uC/4K6T+nXFi95h8vjlPvLA
         T5qR87T9lCL3GH24HSZTSoKPlayTL48Uefr90JyqZMHCF3QPLL6vT8SEo31Wer8oxzu0
         K4eNI26lag9HEg2YLFR7iK9UcDapAvX3K9Qt8FZN5//SPM2Q2D8kc2ri+iBrNIvH+L1m
         czPXQnZJppt7EUjgcCdjy8KebKFVFdtn/9nnoXPUOqGkTqzLK8NbxqY5q9qRXYKhNfKm
         fNmQ==
X-Forwarded-Encrypted: i=1; AL+hErG9F41F1aVjoDkB0GG4n2o+xUHmVdJiL8FJVW7uAbTUKq1lJPqXMvpDNLw/X6SUvvDD7JyT1uJGcK5sdg4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ow8LW952F/qqAxJ9uerN2YY6m9E4IfYKUHGrlRpAz/gRxA4LF
	2AKMNblf2DISpjHyGam+cZ7dUe4QnLOs5CEZwNzUIQUnqdHcpX1+OxAMK3696/vIvyo=
X-Gm-Gg: AZFdTZeGBwhGDHFCz2Q1TafqCCqr1kh09TfbbLjYruEEMDI4Fnf1CbgPtieF4JtsYc+
	Kv5mWVgJqZ3redn9JO0BGMhIqD041dpfXRf61dbgyTWMjvyT/cAQMtTzmMZqDkjsCaFmTyyr3YM
	dHwimHb5c/pOI1RhVT+VdoEdHnuzwODaBTaU98bIgalnWlPxyJ2la7qi/lZraVP63uBSzaDI/67
	ofOOMwLzydY6MIJPXkZEqQ1prBokgln9s+8bb/G/yH6Q1AkcNDXnASR3SFYlQ4Iy5n3JYhU1qbK
	Y/333gYtk2aTmNUAQT0Zam3Y8loXZi4MKGUdH7vOQTNueECNemqc+M0dVPDR/Up9hmjer0qoVVg
	rEEiSxxJqDaGjW3/zNgSs+BFL3PpqlDZKvqtKv0QJENsDLSqNj57xUII61f+wKD13rKKENHtnVA
	4esN8dGgNlVhlJTRfKJEBXmAgjmuBB397bZACxp6QF+9eZFQ+Xw0GV7ijjPYmwgyS1q7Dc0wtnR
	Adu2VbUSUVh6qe9Tf8G+miWoTIASy+D6F+xh4i9pYKeHoeFA9Yh2C4Ni3/P8hC/O0SN1TmypRkS
	dHmlLI8mIOpxwuFooNBlIwIf2y+KI4d2rHGtBZIsS3CaeTEeXgYcCJIY3+e5+kw2vFGI3ABzezI
	3gQbmZYwBL5ZYEcyiA2ir6+5T0YO+CQ+k5tr+U91qvEuMR/0Lk7F4D3DUa2hhk6oj8DJk+DXmIR
	S8AFTV4W1ZiDmaBUgZaJia+8+HWttPQauN2HYNZI5Bn6ASliK0bpt1hKCIogbLsaXwYvSnFZWk9
	7GmXf0Jr3uaK4UCZLOWJjk=
X-Received: by 2002:a53:c7c7:0:b0:67d:bcde:a159 with SMTP id 956f58d0204a3-67df44922b1mr10609143d50.90.1795928515510;
        Sat, 28 Nov 2026 21:01:55 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33e01e1sm13397445d50.23.2026.11.28.21.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:01:54 -0800 (PST)
Date: Sat, 28 Nov 2026 21:01:51 -0800
Message-ID: <87b6c744e6413d49872df0ccbc8798c409df51b6.1795928397.git.chris@chrisdown.name>
In-Reply-To: <cover.1795928397.git.chris@chrisdown.name>
References: <cover.1795928397.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] kho: count bootmem in CmaTotal
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>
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

/proc/meminfo shows totalcma_pages as CmaTotal, but cma_new_area(),
cma_drop_area() and cma_activate_area() only update it for their own
areas. As such, bootmem is never in CmaTotal. Bootmem pageblocks are
MIGRATE_CMA though, so their free pages are in CmaFree, and without any
other CMA areas CmaFree ends up larger than CmaTotal. For example, with
4 GiB over two nodes and kho_bootmem=32M,512M,256M, which is 1056 MiB of
bootmem:

                 cold boot   after KHO kexec
    CmaTotal          0 kB              0 kB
    CmaFree     1071076 kB         988188 kB

Let's add bootmem to totalcma_pages wherever kho_init() adds it to
zone->cma_pages, that is, after init_cma_reserved_pageblock() on a cold
boot, and in kho_account_incoming_bootmem() on a KHO boot. With this
applied, CmaTotal has bootmem accounted correctly after both boots.
This happens long after mem_init_print_info(), so the "Memory:" boot
line doesn't change.

Fixes: 3dc92c311498 ("kexec: add Kexec HandOver (KHO) generation helpers")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kexec_handover.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 7cc87338df24..8efef4a37991 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1886,6 +1886,7 @@ static void __init kho_account_incoming_bootmem(void)
 				continue;
 
 			page_zone(page)->cma_pages += pageblock_nr_pages;
+			totalcma_pages += pageblock_nr_pages;
 		}
 	}
 }
@@ -1950,6 +1951,7 @@ static __init int kho_init(void)
 		for (pfn = base_pfn; pfn < base_pfn + count;
 		     pfn += pageblock_nr_pages)
 			init_cma_reserved_pageblock(pfn_to_page(pfn));
+		totalcma_pages += count;
 	}
 
 	WARN_ON_ONCE(kho_debugfs_blob_add(&kho_out.dbg, "fdt",
-- 
2.56.1

