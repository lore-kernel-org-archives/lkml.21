Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174453;
	b=qscoopOZfbDadyAljrmW4VX7E189ZZhsj+t7ZtF/RZ/NmkyKIFfX+nm5ze4eSehKnRRm
	 UEI6zDMp5JMxQO1IWYTJ5/kEOQbZpNUCpobTacabNJ853cP2nMMN0dSFYl7IR7CFc1dnB
	 vwlxe5q9kATI5yjJWiSNcQJ1Tva3RVy9Oxs3VRdNYDxcwypizLkpPUJFUiaYOjEibELe8
	 xzYfUojGjTYZXxFnQSRzLoTPbMFUiX0f9bZ3do8mURmiOH4SQHFuFFjmvU9QlX4sry2IH
	 7CjScTSVjfjS6l8K1IsKX4EvI2q9a3tgcQaZUo6SQcHKJONwlfw/x/4r4eP2VgXqW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
	b=r5OArEWNl+RP0xPVk9dGuFVpLuv6PLmlIJwOx+SsblpCVCYCzaG8FB3BpnMZw8DQSVzl
	 m2YrECIEri9mPizLOi9DAxf2pk+feoBH6yMMiHiaCqkbteRiIXde0vnOBiThNffXVOUCy
	 WHj44tqzxz+C7HpUUIBoED1mvYUOfpfKCtIkGysm3NzSzggCAJH9V8ulL3SbJvhGlG0HV
	 rwS7Z9H5GFeQkbgpz2raxqioXa3O63sD0GiGBvGxjI4EvHQaz5N4mZm+rmyLy/Uw85EpF
	 Oos8ge3YyePeEnqMVNWLL3vc7Ph64ipRUhfLqHkwAH9gbaaoNN1bu+nbgma5GryxlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wp/tgdVF";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE68606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE68606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wp/tgdVF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso3233767eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174452; x=1797779252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=wp/tgdVF1Mebh1Nqh9HvPoP0TGShrvp+hDo+JqMFHuJryhTvEjfPLxha60K9Ez7j7u
         I1bGsXt3hi8/RbGQbzO+cfIq6YGWcUpQlf1ezIimQExXbYhd3CLK0TmAOg+ruhv/1nIa
         4k73X9YUMj33EWyj+1v0ehghfMdg46iVl82ZhikZQGKLOy0uZmiv0Npc+o90qzqJKNPs
         WxcHJr5uBZS5khxODu604LjhsPfA3p3WWXmti57TWnsN/eSTNAqD2ox2XtnpRQ5++R9C
         prwU9IMVKRS2gyg+o+XTM1kVpm3Fp8vL+E4Ovr2AfRBiEOQfbH5iI6nu0Ho2Kmwzfhiu
         lJRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174452; x=1797779252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xnz/xYyI+g/oLtgWN7D2jiDa32vvu49KBb7hrej9O04=;
        b=UxIBHbzloCEUuu4mPd8Qb+UBzgc+aprM7X91PiUSEirS3SfLfMW0YdaqmTZEND4C/8
         iK/7pSltXfvFsmBmFB6NBG9XUlQhxkYB+/BmG2H8xxoaYRe/W/4Hj02NkqbUfzbydkAJ
         KP6Wow1iwpdwIpG4pILL+pvEbxcTFJ6Od3GpXN1bUjohCQkqrVdu7sELFt1sPzx2ae1m
         SPf6c+aIt3DL3hYXRaI0kwuj6sVZGVe7ZjyOBq7pJRz4+vPu/PFYFRCLCcWvLcOsM/u3
         TZXOjqfqPYTV5Ugcq+Ggl7MVritia4HvgVpepejtU3yX1XLng9Z2WjTZhrCplRGiviGx
         mdUA==
X-Forwarded-Encrypted: i=1; AL+hErEGuIruoSn0Xmz+CTk10UaZQLGOcNhjZBK1aNRFwrP6QLh4Ek/mZXHbjDzSnaoVv2Sa34B5d5fV9Y8FO2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOa7qzUZJMzWblFz72drXZnqNJGZGHRSZyyCBXkVwcqBJ68vxd
	xrX1nALU113/Ajto122WDalb2MZO8HZEP41OR7UNpCVOSqE7aLgD0iro
X-Gm-Gg: AZFdTZeRNXNzkr1VmQdHnq4UF/t/23lvX2R8GBVPk1eRD0Ae1iUSk8cHFjbuaMzk1Hb
	MTJzZNlrGeqcfd0IXgGUP8DP98q4Oi5Ga2cywEiIosF89LAolAVDBWJp10KiGxekcR9jHa0QJ/U
	V9vabqDRUoJuXFsui8x3b4IwHpZYbL81bP52qx+nNagRCOsIRzZ0hGEgzVlQeYTPx3EZaHoxnox
	ecWlygSbD7UjdO/62ji3TOaLs1EfUsFFNeSg1qd3W63TrqkifrooreIddxjHqZGsfA79mUWd9Jk
	vhnaVIECu9hSPpK1T+R2oFglRph8cArQAED/kAppoewrv35wr696Ge4DtY90uiV4HJJJ4Teno2Y
	3VpB9cy+MgtmI6TrdJhIXaynyeTdeWptQ5ZdbpNSKZqpScvgFwb/gEqYchtXl0SJdprQx7+LWXX
	quxneTBJCCznoCTliGLFq5f1FJ5V581ZTa2CXgdN7FbshRp+dvJErJo3fp1xYPZq/QcyYSzQbHO
	vokE/Zh5RJDU2IRXvvmXUImXZom4Ft/1lMrPCt5Xwuk/tbANtWatmvjG7cFHdyYnNM7nG0DfdBg
	ydK+j8RVh/DNJgYeAWUDDer0uZGKt63O5Q==
X-Received: by 2002:a05:7301:688a:b0:372:32a1:b384 with SMTP id 5a478bee46e88-389f642580bmr6021028eec.33.1797174451666;
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm18536129eec.22.2026.12.13.07.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:07:31 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: nvdimm@lists.linux.dev
Cc: linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Pavithra Prakash <pavrampu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-mm@kvack.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [PATCH 1/3] dax/bus: Fix dev_dax range leak when device_add fails
Date: Sun, 13 Dec 2026 20:37:15 +0530
Message-Id: <fddbf8459a1a0fe30522b478c008cbebad979624.1797170921.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797170921.git.ritesh.list@gmail.com>
References: <cover.1797170921.git.ritesh.list@gmail.com>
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

When device_add fails, we never release the ranges which are allocated
by alloc_dev_dax_range(). dev_dax_release() frees the id, the pgmap and
dev_dax, but not the ranges.

So let's explicitly call free_dev_dax_ranges() when device_add() fails.

Fixes: 6268d7da4d19 ("device-dax: Fix range release")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 drivers/dax/bus.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dax/bus.c b/drivers/dax/bus.c
index b809e1a264af..83442430dc01 100644
--- a/drivers/dax/bus.c
+++ b/drivers/dax/bus.c
@@ -1536,6 +1536,7 @@ static struct dev_dax *__devm_create_dev_dax(struct dev_dax_data *data)
 	rc = device_add(dev);
 	if (rc) {
 		kill_dev_dax(dev_dax);
+		free_dev_dax_ranges(dev_dax);
 		put_device(dev);
 		return ERR_PTR(rc);
 	}
-- 
2.39.5

