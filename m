Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876076;
	b=LRKLJkPy8xYhJnrJQJ0FHJvhio+JcqD9DG+Hnwb9GerdrIzWueKNJELICYDE+GcS0ZgX
	 eaWliSc7N3L5y2HuY5cg3ImTeWj9WLdKIjpIBugg713A8c+gIyiDH/HFMXk+Qz625liAw
	 Qr56+X8p9ekS/Hz8xV8SZm8x/bXONuTW8Dm/awj97og7VrgHdse0RNFFNY0LGiru3l4to
	 eU5vueEbPwwLq+Z1lGmZ5qdQXwWBCNEY2RljcthA4oqrbG8vufyjdW/XLh+XStXJ7dhVn
	 PHKuTQ7c6zRLWqGscBFL9jW4n6JkyNbLoPLHsXUZtskHT1RngiCUiqQtqhUvt+qiAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tD+/ANPj6P96Uv5xsPq4DqO6ByR2JTMlq68/w8QTFA4=;
	b=hp3yCdDke1YtUcEcPVcAZLMDjEWI1ATtl8jlYqtFjsySfMaujFnwjQaASASJC/4kj7WC
	 sRUoUlNtkwHFtiy5yHKXKc0I8Vo7iUfMfGG+oD7aZ0ADPR/DMLCcp7Bi1vTo1W30vrfTY
	 4F0CZLd60eZCBu1HZoALEd2KIAXY2U/CIKlNlbQ9AfT+Gz+9aAT3YuEcY1UwXUKgUpSvM
	 DBKkz8fugR8kMlfG+RxYg+b5c0yt22WzsIyuasuUysgyyhCO23mzR2ciQiI5+pMYJ/yFn
	 OdCxx/iubJGY3DuanUdFo1U869Hh0vSG4nMNHkuslinRnKhd0mA8c4iYSWmNCbkzF4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+3T7c3D;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791E46097309
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791E46097309
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+3T7c3D
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3406952c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876075; x=1798480875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tD+/ANPj6P96Uv5xsPq4DqO6ByR2JTMlq68/w8QTFA4=;
        b=r+3T7c3DRTReIh8sMh8aAcHxngYnjzw/vNIt54wuyJsi350vvHbe8L9Ujm1T89matg
         SSTS4ntGCwOY0h7BJLkOIgXdEgzetBDAeA49EHKzKPC3Q5Y5nK/uPKMRGzah+Kb9hKbJ
         GJKaTjzy+Wk8dpSyKcWtFstq/yLJdngzddg9Wjw4sNMpCMq4DugmdNQqQe3RTlHaJVK5
         f4H4Ow68AnGNzkSo4FwMtATmJikkHrA4CHgxWaIEdk58fOApk8hAPqRqnYHfFCKLGqJc
         PMjoHCnjfJLYohNk4UJJeXeUS5Pf6mvHgC6skfDyPDpqRamBNdCrzh2qBibVub++Z7uZ
         tE3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876075; x=1798480875;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tD+/ANPj6P96Uv5xsPq4DqO6ByR2JTMlq68/w8QTFA4=;
        b=qsJrFVxgupactRx6zc/FyJ2D7Q7QT43GeZSBFspt6rILu41UTDZry9kGQpu6tFacU9
         OdooGp7mtMFgHhgi+jvsrzb5pYJH2xVCzFtCRU9kBucxCnpobPusRFQq1CQU54JkomjL
         p74re2YWOcnB9R5qlcLtVtDe2pMO0FOodcAe6OlWI/F+ueytqhTlsTU3JkNUPXJPVlfv
         E+9aUgm9v2Gv1Sd9nlm2SmrwVT4xt+M0klNJSsC6aCN4oQL4ZiN9oUd6CwWEy4dhfbME
         8c0nAA35vHOtMDXG7kaS9YNUT428LAOPsWA87CZgegWYciDDTMdfie9Kk86B4mg8EZXK
         GEcw==
X-Forwarded-Encrypted: i=1; AL+hErFuJf1WFf1amuqVi1wM2O632uOaqAWRm07JMQqRooqdQs2b7ALfu+PrJiXlkI4ZOVuxFooPdLJ5KCy+fRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCrZ+7IFMWaw7oz3XujNJ2lT+ua5TjCLvSLQexDA8gymR1gGKK
	gocHbUIW6O/PtjXZ8Sa2wOd7IvoibrEPkG1qp7gPA4cufGh9eu/fQNnT
X-Gm-Gg: AZFdTZdM6JYZvro9AfPdbIJoURX2EL7Z2AWisNjqwr0ww9m853caUxqwYJNygwEBoqi
	wb79aUdBMz1aV3JEUU7LtO9MsPZOLF5hj8oGw3ay//y4UX9rn3WPGppEXOPh8dtvIekxbbHov0e
	leOBujlCw9PnNISGMFUT6xGl/lcdKSCwsMMsET1/PLwYeqdfguVIsEKywk5KnoQMyf5xlA9tu1d
	67zuYTqVyMHOil8akQWGjlA69XUvwtXf4qjbm5SgXAoOiZNBtTuBPYvhG+bqQY3i17RAAUqYVue
	Q93DclnZG7Ik6NpAEGelLMiY0/sQNg6sGtHbOQzY1tIsnNIaztWKK6Qq1opz6sPCtXZ+ghmOJEl
	9wT+V3EiGRUzkFkUMZmzvC61vd1/Wb9f+jlceLcKZ7xFWuBMpcDU8xg+JxsF6WbUgld9Z/n7MVN
	39DIobwQlzoEP+ZqA+UvrAcAMicewHtlThxLJlt9n4s85ie3U2VdYNfzn1RaasXQHd7+O+ZI15Q
	OS8+SUj6kdotsnTxR2Lr4M2cmjrG/UK4VaLmZ+6i8V41KiowoWJnDMoEODLfXLJT9kS7LH6Si6v
	c+2Ih5//cNR3RAVls3O1KMl5bvFtnQ==
X-Received: by 2002:a05:701a:695c:10b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c14a374e4emr7166009c88.2.1797876075454;
        Mon, 21 Dec 2026 10:01:15 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm27093253c88.0.2026.12.21.10.01.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:01:14 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	kaloz@openwrt.org,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 1/3] MIPS: Use the generic ELF definitions in asm/module.h
Date: Mon, 21 Dec 2026 10:00:57 -0800
Message-ID: <20261221180103.2650564-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221180103.2650564-1-f.fainelli@gmail.com>
References: <20261221180103.2650564-1-f.fainelli@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ELF type aliases and relocation accessors for 32-bit and 64-bit
MIPS match those in asm-generic/module.h. Include that header and
drop the duplicate definitions.

MIPS already selects HAVE_MOD_ARCH_SPECIFIC, so the generic header
leaves struct mod_arch_specific to the architecture. Keep the MIPS
relocation types and accessors for the special ELF64 layout.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
Changes in v2:

- added Signed-of-by, Philippe Reviewed-by tag

 arch/mips/include/asm/module.h | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/arch/mips/include/asm/module.h b/arch/mips/include/asm/module.h
index 724a0882576b..a6a881d258b2 100644
--- a/arch/mips/include/asm/module.h
+++ b/arch/mips/include/asm/module.h
@@ -5,6 +5,7 @@
 #include <linux/list.h>
 #include <linux/elf.h>
 #include <asm/extable.h>
+#include <asm-generic/module.h>
 
 struct mod_arch_specific {
 	/* Data Bus Error exception tables */
@@ -36,15 +37,6 @@ typedef struct {
 } Elf64_Mips_Rela;
 
 #ifdef CONFIG_32BIT
-#define Elf_Shdr	Elf32_Shdr
-#define Elf_Sym		Elf32_Sym
-#define Elf_Ehdr	Elf32_Ehdr
-#define Elf_Addr	Elf32_Addr
-#define Elf_Rel		Elf32_Rel
-#define Elf_Rela	Elf32_Rela
-#define ELF_R_TYPE(X)	ELF32_R_TYPE(X)
-#define ELF_R_SYM(X)	ELF32_R_SYM(X)
-
 #define Elf_Mips_Rel	Elf32_Rel
 #define Elf_Mips_Rela	Elf32_Rela
 
@@ -54,15 +46,6 @@ typedef struct {
 #endif
 
 #ifdef CONFIG_64BIT
-#define Elf_Shdr	Elf64_Shdr
-#define Elf_Sym		Elf64_Sym
-#define Elf_Ehdr	Elf64_Ehdr
-#define Elf_Addr	Elf64_Addr
-#define Elf_Rel		Elf64_Rel
-#define Elf_Rela	Elf64_Rela
-#define ELF_R_TYPE(X)	ELF64_R_TYPE(X)
-#define ELF_R_SYM(X)	ELF64_R_SYM(X)
-
 #define Elf_Mips_Rel	Elf64_Mips_Rel
 #define Elf_Mips_Rela	Elf64_Mips_Rela
 
-- 
2.53.0

