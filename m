Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170572;
	b=BTtfrvcwoqrijyc9S70lEPkXZ9eMq38Z1FeF7cUcR2ADi7rCbWQrPNyQPXj+6q2huq9E
	 b6IZbP1nT5LCu6r3fRT5Mo3GX55OE0YD9x3ob9PKU8QPiqFIMEAv7JTYCpYZrK+LTS1vR
	 +yBoHecKJVOFuJhClhofq0zCOCR2HEySEzMDVVtlQTmAkpnDbe/bDRz7SMaU1744tqa32
	 1ZYchKOuw8QO7d5ysiVhiKzoIAa/vPdMIQnXu3d85go5cGzoI1m90zseqM+Sp0+o1qhjI
	 NNoj00yc2/6fOM8vaOXADVaXiN2hbVtz3JobxL7OWlwy7DrDusqqRVOffe934bjW1hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NmI0yDq2HQChOYJS4M1PCf0H/UJoZMJiSHX1OceQvik=;
	b=J9HTA1zALeVZj3pdzWLCwmr7E62BIRMvXZmPuKbdIt1CERDIhsRC+Zw/+ySkgX+eFYZW
	 tJMRFnecV4pJ/eCPAftGXG4LEnFLxmL26AP6ZkFGpytPzkPq8sh4Y1avGwKQ1JyFNtnpf
	 l/cjMAhKWNnlErd/VHjBHLLoHmqjWzGXjP49jdUZvBeh1ZFDvuLOxDzhd4CqNPwA0bEns
	 xWiJdP5Gi4TYWXtgTAx2nmZcEni71CKV1rH0VrslQuZ9m3iXvVvs1NdACMFPtgmBSztLy
	 3hhSZAME8Kb7wJKtl+fNd7vlAyaxFLCDQYx7CcGr4LuY6otUzYD+TX9GlFsBZKSTmqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IyINptzh;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DEE606A339
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DEE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IyINptzh
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-14373747468so11869988c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170571; x=1796775371; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmI0yDq2HQChOYJS4M1PCf0H/UJoZMJiSHX1OceQvik=;
        b=IyINptzh3QfLiQZALWPH5r/eexDjjmQrLNn/X7QVLanmIVuJMsUjprx+JvtUahrcWF
         ykmDfWHz9WAuTE5HMW4pintekV6Q4dKUu7uLRnFeDMHc8VGY9qjZ3GLQ4DX6dNgc7X5i
         5VAXeme5B1s9YrdV6JWpJwFQ/ilwvrwGKAzCOKct0Jn0BdElJdpAsEcLWF1WwXG72bx4
         xJryUZ7Xj/RyGqRRsTd+qf0ezblS3imXmlO6XtKCGYQcg5ERmtmYcGB7fZ1R8Hy3U972
         QbyH1kdvvs97TePjA5etODPs7ZI0+bOsFNwD1nUCgjsam1M64yXbfqrhC8BvydP11OfZ
         w1Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170571; x=1796775371;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmI0yDq2HQChOYJS4M1PCf0H/UJoZMJiSHX1OceQvik=;
        b=NZORqLyKXRu/1WewQcyX8DG4vf+qPEggNakYMrOx/GdWc0MfhWG2pMbl1YcBy36bq3
         Nu5RA+e9QMkjfBOuaza9HXQy67xwGRR8FZRK8brVGCfbuINwHEelKeHYUvzr6l9+oSLl
         WVeiLj/JvexjdcB4eTgV2hXB+ji4wnZojTL/+SJJmYRlG30SPmW95ANYRBG9U7u6CQLS
         Xmb5NlWvcZsHlX0EsMwNyn4/XsbiBmEhueCKISQpFM5PMeHi1QEk8iJeJujT6pf9RlHl
         GumcXbTMHA2y3HUomMCkb8FpgOSFPbdBpUEKyr5mSceoqCqmYPUC/oPAu8Nl5F2/6lSG
         rp/A==
X-Forwarded-Encrypted: i=1; AL+hErF088tm+rQQgm6Gwg6aFav6bbDVcORdutRkmtgE1SeeQQbwZLvg8ME2ZvrUcQ2cwCFuwSmaz81fiVv5luY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8E1porCIIkRG9wvhjqKIT8rthU1c6E7+n90Zz7VTZidvdNpRTn
	oCXh/2L+BCDfTReShNIJsFcYftTghPVeu3AIMxSpk+pnGIdcMqsg+yr+j5fylDOhPNxu8O0N+YV
	yVrUWDzbAdYh44g==
X-Received: from dlfz24-n1.prod.google.com ([2002:a05:701a:8458:10b0:1b5:b752:2531])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:5f18:b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1b55687ea53mr31493665c88.10.1796170570970;
 Tue, 01 Dec 2026 16:16:10 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:50 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-21-wusamuel@google.com>
Subject: [PATCH bpf-next v4 09/10] libbpf: Resolve typeless ksyms via
 KALLSYMS_QUERY_BY_NAME ioctl
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

libbpf parses all of /proc/kallsyms to resolve typeless ksyms.

Use KALLSYMS_QUERY_BY_NAME instead: exact names, plus "<name>.llvm."
prefix matches. Ambiguous matches at different addresses fail the load.
A missing strong extern still fails and a missing weak extern is 0,
without a text scan.

On any other error (e.g. -ENOTTY on older kernels, or -EPERM), fall back
to the text parser.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 tools/lib/bpf/libbpf.c | 69 ++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 67 insertions(+), 2 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 61a388868373..ea131f47b625 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -31,6 +31,7 @@
 #include <linux/bpf.h>
 #include <linux/btf.h>
 #include <linux/filter.h>
+#include <linux/fs.h>
 #include <linux/limits.h>
 #include <linux/perf_event.h>
 #include <linux/bpf_perf_event.h>
@@ -9427,8 +9428,72 @@ static int kallsyms_cb(unsigned long long sym_addr, char sym_type,
 	return 0;
 }
 
-static int bpf_object__read_kallsyms_file(struct bpf_object *obj)
+static int query_ksym_by_name(int fd, struct extern_desc *ext, bool lto_prefix)
 {
+	struct kallsyms_query_sym sym = {};
+	struct kallsyms_query_by_name q = {
+		.size = sizeof(q),
+		.query_flags = lto_prefix ? KALLSYMS_QUERY_NAME_PREFIX : 0,
+		.query_name = ptr_to_u64(ext->name),
+		.sym = ptr_to_u64(&sym),
+		.sym_len = sizeof(sym),
+	};
+	char prefix_buf[512];
+	int n;
+
+	if (lto_prefix) {
+		n = snprintf(prefix_buf, sizeof(prefix_buf), "%s.llvm.", ext->name);
+		if (n < 0 || n >= sizeof(prefix_buf))
+			return 0;
+		q.query_name = ptr_to_u64(prefix_buf);
+	}
+
+	while (!ioctl(fd, KALLSYMS_QUERY_BY_NAME, &q)) {
+		if (!ext->is_set) {
+			ext->is_set = true;
+			ext->ksym.addr = sym.sym_addr;
+			pr_debug("extern (ksym) '%s': set to 0x%llx\n", ext->name, ext->ksym.addr);
+		} else if (sym.sym_addr != ext->ksym.addr) {
+			pr_warn("extern (ksym) '%s': resolution is ambiguous: 0x%llx or 0x%llx\n",
+				ext->name, ext->ksym.addr, (unsigned long long)sym.sym_addr);
+			return -ENOTUNIQ;
+		}
+		q.pos++;
+	}
+
+	return errno == ENOENT ? 0 : -errno;
+}
+
+static int bpf_object__resolve_typeless_ksyms(struct bpf_object *obj)
+{
+	struct extern_desc *ext;
+	int err = 0;
+	int fd;
+	int i;
+
+	fd = open("/proc/kallsyms", O_RDONLY | O_CLOEXEC);
+	if (fd < 0) {
+		err = -errno;
+		pr_warn("failed to open /proc/kallsyms: %s\n", errstr(err));
+		return err;
+	}
+
+	for (i = 0; i < obj->nr_extern && !err; i++) {
+		ext = &obj->externs[i];
+		if (ext->type != EXT_KSYM || ext->ksym.type_id)
+			continue;
+
+		/* Check exact name and then LTO .llvm.<hash> prefix */
+		err = query_ksym_by_name(fd, ext, false);
+		err = err ?: query_ksym_by_name(fd, ext, true /* lto_prefix */);
+	}
+	close(fd);
+	if (!err || err == -ENOTUNIQ)
+		return err;
+
+	/* Other errors (e.g. -ENOTTY, -EPERM): parse the text file */
+	pr_debug("KALLSYMS_QUERY_BY_NAME failed (%s), falling back to /proc/kallsyms\n",
+		 errstr(err));
 	return libbpf_kallsyms_parse(kallsyms_cb, obj);
 }
 
@@ -9705,7 +9770,7 @@ static int bpf_object__resolve_externs(struct bpf_object *obj,
 			return -EINVAL;
 	}
 	if (need_kallsyms) {
-		err = bpf_object__read_kallsyms_file(obj);
+		err = bpf_object__resolve_typeless_ksyms(obj);
 		if (err)
 			return -EINVAL;
 	}
-- 
2.56.1.911.g883d8bcb20-goog

