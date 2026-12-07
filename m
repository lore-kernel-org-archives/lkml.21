Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617526;
	b=4sqVQJKH5N0qtjDH3BsXOl7WoczNyUm7z9cHTWG/8uuiPfHgZFxW+HCZM44Wiy+mUlzC
	 ZvhStA/3Jwg5Ta+aA2AihkYanqKasH3CYbgDPBerDzw8GBqMwPZVVtL+MwbxQRcroXimo
	 t9Fwl1m3640rsr16JQyku6BGxr8v1QvdkAH8qrfUy4kGV19D9IDvSfVBCF8d0hjEOf94M
	 5D00C6kjJZdvV+z0tSth3EKZTf+tT8RsgZ+vhz0T/6rmk6CY7dEQxulcBOdACxsAvK7KR
	 Be8YaavPb7VsoEe9W3t87zrRYpLQ3aCa5kheoWR+xxTPCr8A+wespT0IZNgvtmDNB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=vY5tni46iHOpQqSPs6Iyjfi6ZwefBWiSf3a3FQzT7/E=;
	b=Ve/1JudFlUKY04q/cNMGmJzODVnCOdzVIuwxs5ynGyifv8thKwfHQ6LyetJo1PQpmNxI
	 nWuF/fkXE+oH5pECANm+WfuCNLW17cMS4e5Lj51mUpDZk4eddnRJIo8I6liAbjy+Tt7JV
	 vGTYLdT80QhJUDq/bbTG354ByslVcfPPezIqLhFThxFM5hN+WPnPFShhDWWDi4u5nCdTV
	 QT306lozigCBqk807ZmhsJ5dP2EuEydhr/EZs5a75qOy5Vs2/Tv3CNA4THdt0Jaow8FSc
	 P+nCulqMDraZ5YAwPAd+L4Dw8QH1xO61E8gXa5C+yF7iI/TdqhQU7XcCnVgwpcQjFow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lwlsTxXf;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9E7606A682
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9E7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lwlsTxXf
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da62357acso3082977d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617525; x=1797222325; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vY5tni46iHOpQqSPs6Iyjfi6ZwefBWiSf3a3FQzT7/E=;
        b=lwlsTxXfsCsXuU2EmTw9FewRRFWiyYvEG0bZTpveghgODtPalAYfjt77dmawrOcqn5
         Yie29S9dKHSNoEJhMrremdLXfguh1zYGsCk74UlOvi/PqhAdxEytxZDA6AyIC/IUahk0
         1aUdOytLWaTiIoQcBRJF2HSjtwFyGUxYDJu1w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617525; x=1797222325;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vY5tni46iHOpQqSPs6Iyjfi6ZwefBWiSf3a3FQzT7/E=;
        b=wSCEG1PBJnvrsvgRA1mKF/LNox8t4RbDbZ1qE3tGlFd/YMHkCXvJ83Eaem5oG2+f35
         vtRNHaGk1y24kwyqhuJp9nvw9ltKVwERzrV6ePEpXxRgzJ8hEJumUu25RYbxPbmd64jF
         9WlutS4jBBbeyLC601Q8DDes5As9cK614/JnyzL4RlkVE8fmAtPWyng9t1njRcTwr8+W
         /EloZbMUiRusQX3ElLlaWC4WqQpgGHaJWCbZrDtTLW7G6fCKwze7QBDvKTm3nEkpwHQb
         C3hyPwdDGULSSi05d7pTknuXVOCXK58z+bZfvh+ucY0J/Dc24j80s9p+Wi0UOBMYqOtD
         eP/g==
X-Gm-Message-State: AB4q+uHIC50HNLguwgPGCYecmy5AsdEypAqtekSA2B1thlmx/jRzUYt4
	jVYbP4/8BASc816A10P7CqguBQb773T2OE2Q0l93cr/dpSE9ZVs6hfgz12OJ5F1JHfk=
X-Gm-Gg: AZFdTZcipmr/Ali9B7mYwhJKVxcBx1MgmbCzQDYpLMBvsWKC+P2hShrf9Vt1AhjK7eq
	4JN7/Yc5SWh9h8U3BqYgmW0PnvK4yIdSf/LnXUQd7AiovhrVA9ArEfSiRVb2VrjtrGk0bEFgFox
	cUhZBDItC0bn/8Jg2ZFo9Z5Mr4BFtJwXw8Pjj4NrRjDnrkdfL7G1pBhfJK9pJbOIB+W0Ngu//ww
	76jDrrMx9WH3ep+QEdkkzgr7aVVWubseO07VKy9e+hUu68rRz8pamVjv2Ny1aLd3MvDS1O+Y8Sx
	YPFHXFTVLX7Npdi9RSR3ahfee+f10hqofbwZDQmICRMmbiYN90NP2th7LfSjIesCAlMGvj9N1/y
	mP6CctU2FS1SJkJ9kzzkUrstjcA8BwzsHXpy55FCIwoZYvUQ+vj7G/SYrH5p91r6TnrY2dq+8VL
	uGAaX9bm0Xz6+SgpK7UG7UNrUeOA4HuAC1dVmVzeGRLyQvXDZBj+pRW+/bTYdidNVy0246Ee0AB
	KLAaZx+U+b+q2iIbS966E6MrqDlvwPt9bIrQcqqV6in8ml/hutZjXqprc1oTG5/c+3Nn4m5TFOd
	v4trbt5s4/k6PdZtEGk2vHREJDN5oiOm2jui+MrTJR1XQeTXQMFTe7BxR1jpIeG0/RInd+/2gJX
	kbvK4rDNGHlnDTJIUK5QJDkVqS61VDJF7F+/9SwgEkUPdWjx65YQk+sEgAbjCaHuJB5VEjaqK4g
	aqks8ek/gUl5zkypGyh1LJEuNR3psodtEElOs+454Z36HAbMMnxmibn/T+GCzKR3M4A2Vh3ITxK
	8n2AsradlswLOXNmZc/PYM=
X-Received: by 2002:a05:690e:b89:b0:67d:b898:4b27 with SMTP id 956f58d0204a3-67f6a41b323mr4429141d50.9.1796617525227;
        Sun, 06 Dec 2026 20:25:25 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be017fdsm4057672d50.3.2026.12.06.20.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:23 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:21 -0800
Message-ID: <f65bb05b09785bd7afcdd8106b40751271f40184.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 09/18] printk: Add ignore_per_console_loglevel module
 parameter
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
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

Once consoles can be given their own loglevels by the controls added
later in this series, there are scenarios where administrators need to
quickly disable them and revert to the global console_loglevel for all
consoles. This is useful for debugging message emission issues or when
needing to break glass in emergencies.

This commit introduces the ignore_per_console_loglevel parameter which
can be set via the kernel command line or at runtime through
/sys/module/printk/parameters/ignore_per_console_loglevel. When set,
per-console loglevels are bypassed and the global console_loglevel is
used for all consoles.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 kernel/printk/printk.c                          | 16 +++++++++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 1b2ae71def21..553bc9f476e0 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -2307,6 +2307,13 @@ Kernel parameters
 			could change it dynamically, usually by
 			/sys/module/printk/parameters/ignore_loglevel.
 
+	ignore_per_console_loglevel [KNL,EARLY]
+			Ignore all per-console loglevel settings
+			and use only the global console_loglevel for all
+			consoles. This can also be set at runtime via
+			/sys/module/printk/parameters/ignore_per_console_loglevel.
+			See Documentation/admin-guide/per-console-loglevel.rst.
+
 	ignore_rlimit_data
 			Ignore RLIMIT_DATA setting for data mappings,
 			print warning at first misuse.  Can be changed via
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index df51a4fbf9c4..0fd263eeb860 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1285,6 +1285,20 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(ignore_loglevel,
 		 "ignore loglevel setting (prints all kernel messages to the console)");
 
+static bool __read_mostly ignore_per_console_loglevel;
+
+static int __init ignore_per_console_loglevel_setup(char *str)
+{
+	ignore_per_console_loglevel = true;
+	return 0;
+}
+
+early_param("ignore_per_console_loglevel", ignore_per_console_loglevel_setup);
+module_param(ignore_per_console_loglevel, bool, 0644);
+MODULE_PARM_DESC(
+	ignore_per_console_loglevel,
+	"ignore per-console loglevel setting (only respect global console loglevel)");
+
 /**
  * is_valid_per_console_loglevel - Check if a loglevel is valid for per-console
  *
@@ -1322,7 +1336,7 @@ console_effective_loglevel_source(int con_level)
 	if (ignore_loglevel)
 		return LLS_IGNORE_LOGLEVEL;
 
-	if (is_valid_per_console_loglevel(con_level))
+	if (!ignore_per_console_loglevel && is_valid_per_console_loglevel(con_level))
 		return LLS_LOCAL;
 
 	return LLS_GLOBAL;
-- 
2.56.1

