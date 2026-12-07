Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679915;
	b=tg610JwLuri8ZoJZSV7DbBXpdClU5xIh28LM1B7biRrbmW+WesKlSoTAX1olqvsMMG3K
	 worWzxDGlZnyg96uCIlZOs0KvK5DdOryp0KwqcSTokndxod999FK2jnigCahv6m2DL99T
	 GGRiX37lS54ouNvRPdOz61gEzWSMqzuGCMpY5TElEnhOrXnBD9W4Wn+njzB92ofXMySdQ
	 LGUa8cYyX/RHkX6YViFCTdwK0ZmtcUs/eqkBbSOzTkFXKA5dhtRBkbNumo3heVHxMB2H2
	 /q3WSQAjGNWb2JFzSdRHWL8T/SyRyQvjwlJbkJWNluTlYx51CetB0KktniQbafnbpsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679915;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/JiNhGkQLwWQzTrRM00YrGxtl6q+J1ZrwTQovKOv0qE=;
	b=IiZXgEftQSYKo1lrNe3xgC1D+TLC0wx3Cl+CmTKFV9hdXU6FaNwxT4J0lLGoTfMZeyz3
	 JTffYKTUvVT1we37BsGa0XROsnDArM01mMcI1mG7gZEjS4vgEHyY9ubjp1qp7OX6fcC0/
	 nM6B1b74AoW/8/TZ1ksEJCSqQBwjiPWoGyVeXXZ2mDmoh27AXBx3mmvnVq+cIEvciUS4R
	 Izy2X6CgHKgNSRKLVQBZW4uVD9l38HDI21260jM6b9+xw+2tGYNBkQMcZXjrh6rk++YUW
	 G4lqOwRu8LuA0FACZWTbSn3++YWwFiznJVJbPQwGgamQFOonJUvLQ8FUFLxm9EbtjQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=acDvAaRF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.58
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010058.outbound.protection.outlook.com [52.101.61.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A63606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A63606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=acDvAaRF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c6H/N1sUyQM7lZ/5q/WkLT1ImzFYCms1uMYo3DiZTiWHNbq6BfwJw4dTi0/rtZyFWGL6xlGMBmu4H70QP+UwFzW5A/+MIE73nWfrr9Q7A60jHRWGjYKZe8aG20ijssFdpp//KOKxlOrYINoMhFDhIsHkK6JNpalQ4Vsy4gKO17z8qbzlfrPfXq+s3uQzL7jEIrmqwdh3D7Bd00OPoEjLyLuDpZw584vqTfdVyetjoaTwTAN4zNXcT+trDN/jkjZgZizwD9DT2QUUuZQqaGWx0WaXrkHmDTKQhIFKeoe/5lEvFrUEueblBg2Gz9rsxROEaAY9/t/neQB2GkRRU5BGGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/JiNhGkQLwWQzTrRM00YrGxtl6q+J1ZrwTQovKOv0qE=;
 b=HRhOAYC/6Kt0LguE/zezPf1SOZV18NwtEOW3BAZ8Jwx7Gu3Hhuf3gJX/Hk6MCZNNqt4BI5tToYj9CwIAZbK6CBHaKGtR4yFgl15WyfBkOY+LZwpNZP0oX/h8yVz2rRTmuFDDQjr3YX6SJXRbNxM/QdCK8DSQLXHnlZW6I7HLfR3vaGqyzeBbT8/TaNLLGuKrJ83Omkqj5v0ZzqmbORatUmjkYRPgwhUvEneKtrasqUy3yCsUXnCDUCDqb1Jfo5tONWpIQe1X3HmNTeTaFWD2LPMM8fsyMg/Dx1uy4d4R9h4frD2cleyAIglgHcmHGiQ0XvBaws+wCtIK7d9/hZ+vcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/JiNhGkQLwWQzTrRM00YrGxtl6q+J1ZrwTQovKOv0qE=;
 b=acDvAaRFgrVSY84KqbSEfha5quxQYjOzmq5Xnvp8nlx+mkMkZcoK+nEacxx/0eya51cIWt8YR3PUgXzM35Xs7QaDmYsXeaCkaYSEn2ybZlfhNXb2gfonYCPTDo0YK3GG/ef0FFKWTUt3EkPS3JF0WUNg5rnV4t5Pea9og7DaPZU=
Received: from PH7PR03CA0001.namprd03.prod.outlook.com (2603:10b6:510:339::26)
 by DS0PR12MB9398.namprd12.prod.outlook.com (2603:10b6:8:1b3::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:45:09 +0000
Received: from SJ1PEPF000026CA.namprd04.prod.outlook.com
 (2603:10b6:510:339:cafe::5b) by PH7PR03CA0001.outlook.office365.com
 (2603:10b6:510:339::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 21:45:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF000026CA.mail.protection.outlook.com (10.167.244.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 21:45:09 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:45:06 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 15:45:06 -0600
Received: from box-0 (10.180.168.240) by satlexmb07.amd.com (10.181.42.216)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 15:45:06 -0600
Date: Mon, 7 Dec 2026 16:45:04 -0500
From: Ivan Lipski <ivan.lipski@amd.com>
To: Julian Braha <julianbraha@gmail.com>
CC: <harry.wentland@amd.com>, <sunpeng.li@amd.com>, <siqueira@igalia.com>,
	<alexander.deucher@amd.com>, <christian.koenig@amd.com>, <airlied@gmail.com>,
	<simona@ffwll.ch>, <linux-kernel@vger.kernel.org>,
	<amd-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH] drm/amd/display: cleanup dead link_hwss_hpo_frl.c
Message-ID: <axco4KMnTBy5gnHd@box-0>
References: <20261204231327.2982965-1-julianbraha@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261204231327.2982965-1-julianbraha@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026CA:EE_|DS0PR12MB9398:EE_
X-MS-Office365-Filtering-Correlation-Id: 78e332e0-ac6e-4d05-189e-08df54ab5d81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261022115727099003|261022105027099003|261021123027099003|261022075727099003|261022113327099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|261009220027099003|261009221727099003|261009223327099003|261009221227099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Bc9/bt5bFFOiurUZC2Zzo6+kiKOsGep/Yr6HdQkLL8/7WKGwPqKStz21BBr0zIHK/xlf1Eswai8xcVS8/vuwDWP42n3vEW7e9mIwTIhaU47dLNywzUdD2VprIZwV+BfsoH7tMrabF/IBztZZs4Lj9Z2VPV2lygVO+NLI5KW7QviRL8vEcSemSrnrkWxsq+P9dqRS+8OAtBicYolBy0BDi/ZMTOFWDDQ5cFsVpXZ43igfmr8ytjpiAo8+etrt2o/uQMMJcs+KBnELRHquNNEcLriaqS9kobf5DZ8ChNFegEDwidbV8K8BCM0dEWgwBTV+KfovWp/CNv5zMYnUuZIjXSZPZvQyAmsCOsR3cm+p5CUA/St0bCyQWeXu/HuannWmk/WQrenuqQC3Wg5injj/cHOmjvxwF9IOpNq2jZuPmZ9S8SqDJs49V3uOSRuKG/fI7XjehL9FAkJlC6Ywt/TsEZRlH3HqrsBeFwzg5rZgcc1g6AOb9dnyDOBpdRzZIgqOlYm1gXRpA4WAuGxTHgVRRe6NWAJVj+dbIhZMB+g8XWt2oXbPrIyeqLuDvKCvKLwFAfOf56gnMdoJYwtzl40SS11fyaA1ytnsK15uoPZgYGML411G75OmRvB7YplUWjo60kE5QGSYWhL71oa87wPGZvEPmzKtmEvFNC69HmNkditKpzW3C8FHZewvDQ3DTQPT//Tqr8kvsOZ5XKWxSyhbRw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261022115727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zsRfOhRoJvqjHeGqcaS3xH9xjJdR1mLZP79Xrw6hdW2xtWsAWEI58lcKylFjmZWSvWdoqqZA7j1/7poeZAe7oVEqYFL8fRySIFKLJONJf4QMUOqBn2ZuKeDvKOpNVya6NjQ3R52o9R+U/muajt1kvUJy8rcsXJAE5ff2rqFOdpCnDx1rR8wdQdN+aWuY3Xb0Y5COH6zB8fsF8UIMQYtCHggHc5pnnqa+2nWd2MC5uA016ZQdgcdjV6JpWMmjiEVhc/qXA9VkTRrqbWD8kiDjCsoQmDMEA385i/egC7XqwDf1ba2ATuvMrmRW9IHOa2a8GrW6pflCZEEEXoebwGQMoVbip4kQNHs7/dBoIc0qaPEr9XKTUUbm6R0h9ugMYoG5RPTHNtXyIrBf0+SxsPJKt+olDlMjspfcH+PNomeKFtwbgiQvMPoQOwfe6pueAHtf
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:45:09.4060
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78e332e0-ac6e-4d05-189e-08df54ab5d81
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000026CA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9398

On Fri, Dec 04, 2026 at 11:13:27PM +0000, Julian Braha wrote:
> The link_hwss_hpo_frl.c file in drivers/gpu/drm/amd/display/dc/link/ has
> always been dead code, since it was created with:
> commit fd2492667680 ("drm/amd/display: move link_hwss to link folder and
> break down to files").
> 
> Commit bc33f5e5f05b ("drm/amd/display: create accessories, hwss and
> protocols sub folders in link") deleted the header link_hwss_hpo_frl.h but
> seemed to miss this link_hwss_hpo_frl.c file, when creating hwss/. 
> 
> Later, commit cbb8e2044b9e ("drm/amd/display: Add DC link support for
> FRL") created a copy of link_hwss_hpo_frl.c in hwss/ which is not dead.
> 
> drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c is not referenced
> by any Makefile, and is not included as a header.
> 
> Let's clean up this dead code.
> 
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
Reviewed-by: Ivan Lipski <ivan.lipski@amd.com>
> ---
>  .../amd/display/dc/link/link_hwss_hpo_frl.c   | 62 -------------------
>  1 file changed, 62 deletions(-)
>  delete mode 100644 drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
> 
> diff --git a/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c b/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
> deleted file mode 100644
> index 4b5eccd994c4..000000000000
> --- a/drivers/gpu/drm/amd/display/dc/link/link_hwss_hpo_frl.c
> +++ /dev/null
> @@ -1,62 +0,0 @@
> -/*
> - * Copyright 2022 Advanced Micro Devices, Inc.
> - *
> - * Permission is hereby granted, free of charge, to any person obtaining a
> - * copy of this software and associated documentation files (the "Software"),
> - * to deal in the Software without restriction, including without limitation
> - * the rights to use, copy, modify, merge, publish, distribute, sublicense,
> - * and/or sell copies of the Software, and to permit persons to whom the
> - * Software is furnished to do so, subject to the following conditions:
> - *
> - * The above copyright notice and this permission notice shall be included in
> - * all copies or substantial portions of the Software.
> - *
> - * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
> - * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
> - * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
> - * THE COPYRIGHT HOLDER(S) OR AUTHOR(S) BE LIABLE FOR ANY CLAIM, DAMAGES OR
> - * OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
> - * ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR
> - * OTHER DEALINGS IN THE SOFTWARE.
> - *
> - * Authors: AMD
> - *
> - */
> -#include "link_hwss_hpo_frl.h"
> -#include "core_types.h"
> -#include "virtual/virtual_link_hwss.h"
> -
> -static void setup_hpo_frl_stream_attribute(struct pipe_ctx *pipe_ctx)
> -{
> -	struct hpo_frl_stream_encoder *stream_enc = pipe_ctx->stream_res.hpo_frl_stream_enc;
> -	struct dc_stream_state *stream = pipe_ctx->stream;
> -	struct pipe_ctx *odm_pipe;
> -	int odm_combine_num_segments = 1;
> -
> -	/* get number of ODM combine input segments */
> -	for (odm_pipe = pipe_ctx->next_odm_pipe; odm_pipe; odm_pipe = odm_pipe->next_odm_pipe)
> -		odm_combine_num_segments++;
> -
> -	stream_enc->funcs->hdmi_frl_set_stream_attribute(
> -			stream_enc,
> -			&stream->timing,
> -			&stream->link->frl_link_settings.borrow_params,
> -			odm_combine_num_segments);
> -}
> -
> -static const struct link_hwss hpo_frl_link_hwss = {
> -	.setup_stream_encoder = virtual_setup_stream_encoder,
> -	.reset_stream_encoder = virtual_reset_stream_encoder,
> -	.setup_stream_attribute = setup_hpo_frl_stream_attribute,
> -};
> -
> -bool can_use_hpo_frl_link_hwss(const struct dc_link *link,
> -		const struct link_resource *link_res)
> -{
> -	return link_res->hpo_frl_link_enc != NULL;
> -}
> -
> -const struct link_hwss *get_hpo_frl_link_hwss(void)
> -{
> -	return &hpo_frl_link_hwss;
> -}
> -- 
> 2.56.1
> 
