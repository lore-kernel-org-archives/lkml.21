Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001425;
	b=cXlMEwTLdfh5cyLLhOXjXUPtsuaSANZu5XQcxTv1JiaqRer1+zV9OygeAk2iutcs7lWP
	 Z8xGArgN/HAm84g055SzXrbkotbphM+NiUZtQq5/VaoTsXJNmn61mkFVDp7CZElNKpamd
	 dzgLm5ubnmazyRCY8k5K91pwzzXk6JfrnvWJrKLoqfMabptGEHWygj/DdPx/ky+trBMSZ
	 Of3JbUC2ZbDAtcJs6XmGui+b3Jjvs66+vgwI3wt6hTvJF98S+TSr8SU+CJ1Pfv7R+ToR/
	 xuNWw3fS7ZILvWWjwTsnU8BRIuNcjaFgcLWSB0j+3kJQcXUnXQiLf0DKCEZQL2pcjmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=yYTUbK5GDfsONpyBpkE5GdAVRjU0ENYS5GG6MbRMisw=;
	b=guRJZjzf9K1aNED65jNrgPAIlHqNlT80UWACg+6RpAyUqYk+HWCE6lgarK1OQxCtGfIk
	 QYC69MSXZUru4IiKatoWzBENX65s9Oq4XyPWm49e6vKXNjsRulZNgPmhZUiXZwNEMcRBV
	 9ZwLfgIrkeV7PYUpYkM6+82bkxmqZjSwJVDgwZsYbvCDRcwocuczQ0Hk+2QTPKiJAkZat
	 OlUi/yPo7zfCXTwcCTYYvs8+pIhwFKVmpdd/q8fj7GQOGfOChWmuzAA17jNfKLeIykKlq
	 P3DYIfEVu/YqflSdYVIETnvhMMnqAB+Z6PLLrBVOOJeOIvu24kDg31KMAU8cl6VhTPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXpxWneY;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DDB606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DDB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXpxWneY
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4a435d8cdaaso2183994f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001423; x=1796606223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yYTUbK5GDfsONpyBpkE5GdAVRjU0ENYS5GG6MbRMisw=;
        b=iXpxWneY7NWzDfM3Y6gD3HHAWz0NGUKohFNkaJdB/5Zq7UEwxKSqfHJ4f854Je7yVs
         Bp5vmDkFkYJw3zbCHLJQ+28q1mZ6VDLzhMZVIVrPIokqkWm6rcxxtAGDHs0N5UKUm/kc
         J8NSErxusjnr2gfeo9jDe/hJ0J/ESkjtaZowmXxbBdADjAk/LERF2mi8miUxrQh3Io80
         AEBE2OTuDEG1k4K/VAEobTHPX+x/2Y3Nf+TrA8nCitj/c618f1zYz+xtTmtVNgvDR8Xh
         44mUpAeaSyoJ9k+HsqAKh29UWNf+hH76NrWMFMlsZQgHzdT+fzWNC9HoWF96xv69zbr6
         Oziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001423; x=1796606223;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYTUbK5GDfsONpyBpkE5GdAVRjU0ENYS5GG6MbRMisw=;
        b=H73f1VuV0XpHhepeal9Oq4xRbD4rDx5DOOszwqC1BKarOuCt/NVRVK5/cmkgz33JB5
         Xubg4tBri1lDMe3FuqhyKXPG22LeBzozCRc1otQcLrsmA4iXkytCopY+gJxGlAajPpMV
         qMEhIAo3eRhnuxxjpEJoPl6Mikz5EgERvzQ6e8TdxVTHSv4J9oi9l+XM67xn6CDSt1Mn
         q/wOy49LAjrPoBivNq3COy7LnekytMdHqbbdDzn6Ew8X1hTstHUWgpmKfR1wbV7hCXrD
         gZR3QIH0E8w9Ie4ZwCkql2vym3/1coWTBCJJM/4vnob9zU/ADO0yqzSdrC7JgF9nJp2g
         b2FQ==
X-Forwarded-Encrypted: i=1; AL+hErE9yh/CwWlj9mM6hSINz5SORCrgxIr8kh+aFTBqrHV8jOZK1yboupA5nfao8TohHdhILWW/Z3nR1bpGmxo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qzCWd+3FFsNCnsIplcw2WhpD2fWtMBJfZ908toOcMihdQrQTF
	JLu8am+ogmeZmrBnxUBHNhOxt6txNc2K20zsOdmMtb/r53L3z1OK1ipSPJTEFBLcFrA=
X-Gm-Gg: AZFdTZcnZpz2vmlqOcU0nSdYeBjg2CmiNFEbqjZic+axmAHDZebRnLloFLLeRtkmeol
	HLzyIMpwyhHaOINak34u0zow3U5WlmM3785wErlCzWYFppvl3K5JntQDXXI8Fw0EVaDExUrjQmL
	OZ3X6vLJa2uvEWDs7XTJAznOkHGhhQyL3Joo9DQFQEu7QtuHJvYOhFNfAFHGqukDWr8Nm/cCdp2
	+6oyKiq8fIXsYjpaIQtFCm7NL8X8w4HnmBUxS03VFUp9S6RTYq9uhokluxcSiHe6jYaA3CjmRHm
	HT+7MBxYnA/k0M1+zd6xdoUXNdyPkwsFO1ef4rFVa1nM4REowV/hd4zW2zto/Iyz9joOYY4tvwd
	hiJxKPsr3xgJulT9pCI/CVKIG/RhcLCykJrBzhGnzsBez4MM8rBrXbPYlxsnnvJS63hg+HBpSFO
	FrvOp/qcfKsbkco6cfiYtFs/L14VoZCxTkaxAjWW5E9gV4nfOvYAvjopRD/zk+2uZhNyCU8SYLf
	Ju5jSLtT9dYUE5R63pnG9rZ5HqvJgBLMyR6mapvFHUpQUMw5qD46Ka9/9n4gBwFlioweExm4KVB
	fxtqMkZaQYvPPpfrwjP2/IZdLWtgcvGOfwm6
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id 5b1f17b1804b1-4bb88785d24mr624462305e9.0.1796001423099;
        Sun, 29 Nov 2026 17:17:03 -0800 (PST)
Received: from [192.168.1.11] ([31.94.68.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm67144745e9.1.2026.11.29.17.17.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:17:02 -0800 (PST)
Message-ID: <dd25c767-190d-4ba7-aa67-0f537099c391@gmail.com>
Date: Mon, 30 Nov 2026 01:17:01 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Richard Lane <richardlanedev@gmail.com>
From: Richard Lane <richardlanedev@gmail.com>
Subject: [PATCH v5 3/3] drm/amd/display: report synced displays to PowerPlay
 on DCE <= 10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On DCE 11.0 and 11.2, bw_calcs() computes all_displays_in_sync via
resource_are_streams_timing_synchronizable(), and
dce11_pplib_apply_display_requirements() copies it to
pp_display_cfg->all_displays_in_sync.

However, DCE 6, 8, and 10 (including iMac15,1 on DCE 8 and iMac17,1 on
DCE 10) use dce100_validate_bandwidth()—which does not call
bw_calcs()—and dce_pplib_apply_display_requirements() in
dce_clk_mgr.c, leaving pp_display_cfg->all_displays_in_sync unset
(false). Because PowerPlay is not informed that the streams have
synchronized vertical blanking intervals, SMU7 prevents MCLK switching
at idle or causes modeset underflows.

Set context->bw_ctx.bw.dce.all_displays_in_sync in
dce100_validate_bandwidth() using
resource_are_streams_timing_synchronizable() and copy it to
pp_display_cfg->all_displays_in_sync in
dce_pplib_apply_display_requirements(), matching the existing DCE 11
flow.

Signed-off-by: Richard Lane <richardlanedev@gmail.com>
---
 .../gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c  | 3 +++
 .../drm/amd/display/dc/resource/dce100/dce100_resource.c | 9 +++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c
index d891b3bfe2a1..1dd302ad19aa 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dce100/dce_clk_mgr.c
@@ -320,6 +320,9 @@ static void dce_pplib_apply_display_requirements(
 {
 	struct dm_pp_display_configuration *pp_display_cfg = &context->pp_display_cfg;
 
+	pp_display_cfg->all_displays_in_sync =
+		context->bw_ctx.bw.dce.all_displays_in_sync;
+
 	dce110_fill_display_configs(context, pp_display_cfg);
 
 	if (memcmp(&dc->current_state->pp_display_cfg, pp_display_cfg, sizeof(*pp_display_cfg)) !=  0)
diff --git a/drivers/gpu/drm/amd/display/dc/resource/dce100/dce100_resource.c b/drivers/gpu/drm/amd/display/dc/resource/dce100/dce100_resource.c
index 97ea22af5d2b..0c4b51c46f64 100644
--- a/drivers/gpu/drm/amd/display/dc/resource/dce100/dce100_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/resource/dce100/dce100_resource.c
@@ -888,6 +888,14 @@ enum dc_status dce100_validate_bandwidth(
 		/* TODO implement when needed but for now hardcode max value*/
 		context->bw_ctx.bw.dce.dispclk_khz = 681000;
 		context->bw_ctx.bw.dce.yclk_khz = 250000 * MEMORY_TYPE_MULTIPLIER_CZ;
+		context->bw_ctx.bw.dce.all_displays_in_sync = context->stream_count > 1;
+		for (i = 1; i < context->stream_count; i++) {
+			if (!resource_are_streams_timing_synchronizable(context->streams[0],
+									context->streams[i])) {
+				context->bw_ctx.bw.dce.all_displays_in_sync = false;
+				break;
+			}
+		}
 	} else {
 		/* On DCE 6.0 and 6.4 the PLL0 is both the display engine clock and
 		 * the DP clock, and shouldn't be turned off. Just select the display
@@ -900,6 +908,7 @@ enum dc_status dce100_validate_bandwidth(
 			context->bw_ctx.bw.dce.dispclk_khz = 0;
 
 		context->bw_ctx.bw.dce.yclk_khz = 0;
+		context->bw_ctx.bw.dce.all_displays_in_sync = false;
 	}
 
 	return DC_OK;
-- 
2.55.0
