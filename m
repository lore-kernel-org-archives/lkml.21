Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899075;
	b=mnTqU1U41WpyPs1WzFV2ZDjB3CBhdxXxvZdWQY9Y7iUaYOk2UCitVUD+lZzoYsN1CK3L
	 CfMO7qcAq3wn7fuv9z2HcCVn585wtG1EeJhTfJ2EY0W1NXiJAzdiOoAqKnPbNbkDKFTib
	 9lUoHNm1WgX7HGIoEK8KUqHDUgXtKBH/wGqqeUSOquL8sjk0NkeFmDuEW9tbGRIq4FlEi
	 M1xQBQcH7DE1Nak35vT/TNYjUNNL/k9ciYwDF3/LGToK/KrrSV7HKBPVCY2BsF6MSh9z3
	 c1WANQKKwiTPnR2kmsJapgo2EQVaUV5uuGrmMcrjuJKRzlNEeebaIkoyEDaGTVm26sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
	b=fF0+Qebxq9/C3w/nzsuNRsAA+imqeGkA181QsBd2G1xvFqIy3ZZuMklH6tWMr11F0Lr6
	 NMtfhl/SUV7IPvVASgrf4rJA3FrlWcE0vPZj+aB/cicuIfq6u8BNw0/n81DzgkH03J2lq
	 aOCSEcwzhSmQMNrGMiu5uxC5xIjTieYJjYMyXooL1DI+pzdSFwmF4va2U7HL8qtHWSvDS
	 UC94CwfzUVslgwzBCE3n87eOe9UAieN7lldagoX3jODSAxxOPiBnV52phWDDjCrLnRC7a
	 5imF7cD7vxbgSuBWY0P4rGH2xZkgE5uEDZpZsueN7yvyM6HS/XDU0Kw7xwJOazeF/zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrsCMY55;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E90A60A260C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E90A60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrsCMY55
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6d68de53053so1480120eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899071; x=1797503871; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=CrsCMY55IT0PwNRX+Pv/xUTl5WJodg8iNvv39V0ET4AbfP/lRDEXFReutRIEA2hiRX
         h4bI/hL1pF0XVInrzbTwpQG32CeQIJwkY8pxmWW/1gmPjOKWAJb7ehqR/iVcYeTrdpl+
         n54+YXHLkgo3HZ5IkKr3t5DeQL51dFiVnlrf3Mb9zXlhILkESDyCWryr2OogDdCkIiOs
         5Oc7S5KBWwIhJs388hPzspcOXTphEw7OC3okw3zSaWR6dbe0tkbyvJpFjG5qveQLz5tM
         giTM0CFMoNZ/nM11rTQkqAzfxcxstsPGQCdB8HNuoNGyom3BeCDYoMJaMFjJJobYspvO
         UN1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899071; x=1797503871;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=BSnyQa4kOZjf9ntqSdjgcrtBsSWoDEYPfpJ9sbX1XIN6rCp1M0uC0iMCb7du1/pNrt
         EQPijBAWs8lSmFryY1ogtoubwC+WVP7xUb8uUt3mHth98jguVJkpYr2/a8Ldg68uKP5m
         PRNhK0LHBh8CWA7MQZIm/rU5cqKMlLfm3HpDF4o/iRcocMgLv2zPzARx50+AOez2rzm3
         Zr+Otwne6GJ1T/rlEbBQH0KIxVnpf4MtPr04r9b6x7xeRVzyxSQ7dUEfQe1EqbDC8o1t
         2IoiO/O+cb+2KagQsAzRXb+/CMPdCcQpYgRwXbj+IOqExZVxH3pChRkYro6u5j5ZATZd
         tmEQ==
X-Forwarded-Encrypted: i=1; AL+hErHQHrXu4GhKqVDZSO0BFBbA6Cq/0M93ffXHv2m5D6rYh8yRGXlJtvj9R47cYiLfr7Qn+NlDcDuuzrG8IJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2wCajzCeq10UNdJ94XD8N8kUuyXSSbKY55qUqc+fmI1Cdsxp6
	tKTd/ABk8ttPemo9T0dT5JI/0QoZtZ5+XZ3mIyvCKUUyiHR+rtjtTSBQ
X-Gm-Gg: AZFdTZethIqpVSoMKmq+ckgsaqyZKRZkFziZhMkKWPanogiN4igk5qEnc6AObgSefts
	OTC202tRECpxYm9NqOVcCFv207W4C4r57/rQMQr8cxqWld4VfKbV8mqbpeZKc+zjK9ED2wk3e2J
	JjH3CQwLdWvszItG96EXJbW0cl0O+gG3ujfAr98X1Ci4YnDLGGkF5qEC+5oHtPGiCtnMnQHjLts
	KL5YHTe84HVnKMaH1pnK62OJ66MoTuZTWLFcKImt/CCuFmJDgk2oKckqhXklGsUDZyUo6CV4B5i
	eh6rryzpDMT7p6cKEtGBl1ggwZ2umfFO7kUIVWCByG0gvh13n1aAwIfZNhUEq9SGa6nBTctd2Sg
	V6P+f8hb6FzD4KZDvBI6+c3UvwZAJkEwR4NNnb5Cwqqo8O9eP0uEvWJm9Olunq6F7ehssKprrUm
	Usx/HevNQvBie+njZpB5dd4YSaOB4xxdPpeYQlvIeflf0EIzJrQwXESVVo6eqjg7HtUmLxIVBKM
	YCtfIVqEf/XTr2NAGW7XSviK1wQhk5SbdGrdlu9JH3HAfSWjnDXgvGuCt1Mf0FByWF9QarfblG0
	6cRoLoPZrEe/AcUR0YaKnVOQ3gUtFZ8ISQt/+ypX/8qgaqrK97FLL1j1ge2eNH/3Dus6/veSO/M
	ImPdlYNNPVsTkhSVFBlXNPS4ok2A/Y2XMwO4F2igfMzYZSM8SBG9tgk9Xd1IVtnwtviGHkNNLSA
	EFfBPan998RW4GkVkGr8tSyWcVhW55dzEPhEguch9FajQ+5b45YsYFEIGSWZ1uFnX54tlOkofG3
	co=
X-Received: by 2002:a05:6820:858b:20b0:71a:f86d:a44a with SMTP id 006d021491bc7-71c29caba18mr2908198eaf.82.1796899071288;
        Thu, 10 Dec 2026 02:37:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:37:41 -0700
Subject: [PATCH v5 7/7] nvmem: u-boot-env: propagate cell registration
 errors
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
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-7-6cf034d74f35@gmail.com>
References: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
In-Reply-To: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

When registration of an environment variable fails, the parser reports
success with an incomplete set of cells. It also leaves the OF node
reference for the rejected cell unclaimed.

Return the error and release that node. The layout core now removes
cells added earlier in a failed probe; the legacy provider already
unregisters its managed NVMEM device when its probe fails.

Fixes: 7c8979b42b1a ("nvmem: u-boot-env: use nvmem_add_one_cell() nvmem subsystem helper")
Cc: <stable+noautosel@kernel.org> # needs preceding layout-cell cleanup patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/layouts/u-boot-env.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/layouts/u-boot-env.c b/drivers/nvmem/layouts/u-boot-env.c
index f1fb206846ff..96be020f0fbf 100644
--- a/drivers/nvmem/layouts/u-boot-env.c
+++ b/drivers/nvmem/layouts/u-boot-env.c
@@ -55,6 +55,7 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 {
 	char *data = buf + data_offset;
 	char *var, *value, *eq;
+	int ret;
 
 	for (var = data;
 	     var < data + data_len && *var;
@@ -80,9 +81,13 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 		}
 
 		if (layout)
-			nvmem_layout_add_cell(layout, &info);
+			ret = nvmem_layout_add_cell(layout, &info);
 		else
-			nvmem_add_one_cell(nvmem, &info);
+			ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			return ret;
+		}
 	}
 
 	return 0;

-- 
2.53.0

